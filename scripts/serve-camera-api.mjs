import { constants } from 'node:fs';
import {
  lstat,
  mkdir,
  open,
  readFile,
  readdir,
  realpath,
  stat,
} from 'node:fs/promises';
import { createServer, request as httpRequest } from 'node:http';
import {
  dirname,
  extname,
  isAbsolute,
  join,
  relative,
  resolve,
} from 'node:path';
import { fileURLToPath } from 'node:url';

const root = dirname(dirname(fileURLToPath(import.meta.url)));
let photoRoot = resolve(
  process.env.PHOTOBOX_WEB_PHOTOS_DIR ?? join(root, 'web-photos'),
);
const host = '127.0.0.1';
const port = 8080;
const flutterPort = Number(process.env.FLUTTER_WEB_PORT ?? 8081);
const maxUploadBytes = 50 * 1024 * 1024;
const imageTypes = new Map([
  ['.jpg', 'image/jpeg'],
  ['.jpeg', 'image/jpeg'],
  ['.png', 'image/png'],
]);
const allowedWebOrigins = new Set([
  'http://127.0.0.1:8080',
  'http://localhost:8080',
  'http://[::1]:8080',
  'http://127.0.0.1:8081',
  'http://localhost:8081',
  'http://[::1]:8081',
]);

if (
  !Number.isInteger(flutterPort) ||
  flutterPort < 1 ||
  flutterPort > 65535 ||
  flutterPort === port
) {
  throw new Error('FLUTTER_WEB_PORT must be a valid port other than 8080.');
}

function isWithin(parent, candidate) {
  const pathFromParent = relative(parent, candidate);
  return (
    pathFromParent === '' ||
    (!isAbsolute(pathFromParent) &&
      pathFromParent !== '..' &&
      !pathFromParent.startsWith(
        `..${process.platform === 'win32' ? '\\' : '/'}`,
      ))
  );
}

function applyHeaders(response) {
  response.setHeader('Cross-Origin-Opener-Policy', 'same-origin');
  response.setHeader('Cross-Origin-Embedder-Policy', 'require-corp');
  response.setHeader('Cross-Origin-Resource-Policy', 'same-origin');
  response.setHeader('X-Content-Type-Options', 'nosniff');
}

function sendJson(response, status, body) {
  applyHeaders(response);
  response.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
  });
  response.end(JSON.stringify(body));
}

function sendError(response, status, message) {
  sendJson(response, status, {
    message,
    status,
  });
}

function validateOrigin(request) {
  const hostHeader = request.headers.host?.toLowerCase();
  if (!['127.0.0.1:8080', 'localhost:8080', '[::1]:8080'].includes(hostHeader)) {
    throw Object.assign(new Error('Use localhost:8080 or 127.0.0.1:8080.'), {
      status: 403,
    });
  }
  const origin = request.headers.origin;
  if (origin && !allowedWebOrigins.has(origin)) {
    throw Object.assign(new Error('Cross-origin requests are not allowed.'), {
      status: 403,
    });
  }
}

function normalizePhotoPath(value) {
  if (!value || value.includes('\0')) {
    throw new Error('Photo path is missing or invalid.');
  }
  const segments = value.replaceAll('\\', '/').split('/');
  if (
    value.startsWith('/') ||
    /^[A-Za-z]:/.test(value) ||
    segments.some((segment) => !segment || segment === '.' || segment === '..')
  ) {
    throw new Error('Photo path must be relative to the web photo folder.');
  }
  return segments;
}

async function getPhotoDirectory(value, create = false) {
  const segments = normalizePhotoPath(value);
  const directory = resolve(photoRoot, ...segments);
  if (!isWithin(photoRoot, directory)) {
    throw new Error('Photo path is outside the web photo folder.');
  }
  if (create) await mkdir(directory, { recursive: true });
  const actualDirectory = await realpath(directory);
  if (!isWithin(photoRoot, actualDirectory)) {
    throw new Error('Photo path resolves outside the web photo folder.');
  }
  return actualDirectory;
}

async function readUpload(request) {
  const chunks = [];
  let length = 0;
  for await (const chunk of request) {
    length += chunk.length;
    if (length > maxUploadBytes) {
      throw Object.assign(new Error('Uploaded image exceeds 50 MB.'), {
        status: 413,
      });
    }
    chunks.push(chunk);
  }
  if (length === 0) throw new Error('Uploaded image is empty.');
  return Buffer.concat(chunks, length);
}

async function uploadImage(url, request, response) {
  const contentType = request.headers['content-type']?.split(';', 1)[0];
  const extension = url.searchParams.get('extension')?.toLowerCase();
  const path = url.searchParams.get('path');
  const filename = url.searchParams.get('filename');
  const allowedExtension =
    extension === 'jpg' || extension === 'jpeg'
      ? '.jpg'
      : extension === 'png'
        ? '.png'
        : null;
  const expectedType = allowedExtension === '.png' ? 'image/png' : 'image/jpeg';

  if (!allowedExtension || contentType !== expectedType) {
    throw new Error('Only JPEG and PNG image uploads are supported.');
  }
  if (
    !filename ||
    filename === '.' ||
    filename === '..' ||
    /[\\/\0]/.test(filename)
  ) {
    throw new Error('Photo filename is invalid.');
  }

  const directory = await getPhotoDirectory(path, true);
  const imagePath = resolve(directory, `${filename}${allowedExtension}`);
  if (!isWithin(photoRoot, imagePath)) {
    throw new Error('Photo filename is outside the web photo folder.');
  }
  try {
    if ((await lstat(imagePath)).isSymbolicLink()) {
      throw new Error('Photo filename must not be a symbolic link.');
    }
  } catch (error) {
    if (error.code !== 'ENOENT') throw error;
  }

  const bytes = await readUpload(request);
  const noFollow = constants.O_NOFOLLOW ?? 0;
  const file = await open(
    imagePath,
    constants.O_WRONLY | constants.O_CREAT | constants.O_TRUNC | noFollow,
    0o600,
  );
  try {
    await file.writeFile(bytes);
  } finally {
    await file.close();
  }

  sendJson(response, 201, {
    data: { filePath: imagePath },
    message: 'success',
    status: 201,
  });
}

async function listImages(url, response) {
  const directory = await getPhotoDirectory(url.searchParams.get('pathImage'));
  const entries = await readdir(directory, { withFileTypes: true });
  const paths = [];
  for (const entry of entries) {
    if (!entry.isFile() || !imageTypes.has(extname(entry.name).toLowerCase())) {
      continue;
    }
    const imagePath = resolve(directory, entry.name);
    const actualPath = await realpath(imagePath);
    if (isWithin(photoRoot, actualPath)) paths.push(actualPath);
  }
  paths.sort();
  sendJson(response, 200, {
    data: paths.map((filePath) => ({ filePath })),
    message: 'success',
    status: 200,
  });
}

async function servePhotoPreview(url, response) {
  const requestedPath = url.searchParams.get('pathImage');
  if (!requestedPath || !isAbsolute(requestedPath)) {
    throw new Error(
      'Photo path must be an absolute path returned by this API.',
    );
  }
  const imagePath = resolve(requestedPath);
  if (!isWithin(photoRoot, imagePath)) {
    throw new Error('Photo is outside the web photo folder.');
  }
  const actualPath = await realpath(imagePath);
  if (!isWithin(photoRoot, actualPath)) {
    throw new Error('Photo resolves outside the web photo folder.');
  }
  const type = imageTypes.get(extname(actualPath).toLowerCase());
  if (!type) throw new Error('Only JPEG and PNG images are supported.');

  const fileInfo = await stat(actualPath);
  applyHeaders(response);
  response.writeHead(200, {
    'Content-Length': fileInfo.size,
    'Content-Type': type,
  });
  response.end(await readFile(actualPath));
}

function proxyToFlutter(request, response) {
  const upstream = httpRequest(
    {
      hostname: host,
      port: flutterPort,
      method: request.method,
      path: request.url,
      headers: {
        ...request.headers,
        host: `${host}:${flutterPort}`,
      },
    },
    (upstreamResponse) => {
      const headers = { ...upstreamResponse.headers };
      headers['cross-origin-opener-policy'] = 'same-origin';
      headers['cross-origin-embedder-policy'] = 'require-corp';
      headers['cross-origin-resource-policy'] = 'same-origin';
      headers['x-content-type-options'] = 'nosniff';
      response.writeHead(upstreamResponse.statusCode ?? 502, headers);
      upstreamResponse.pipe(response);
    },
  );

  upstream.on('error', () => {
    if (!response.headersSent) {
      sendError(
        response,
        502,
        `Flutter web server is not available on port ${flutterPort}.`,
      );
    } else {
      response.destroy();
    }
  });
  request.pipe(upstream);
}

function proxyWebSocket(request, socket, head) {
  const upstream = httpRequest({
    hostname: host,
    port: flutterPort,
    method: 'GET',
    path: request.url,
    headers: {
      ...request.headers,
      host: `${host}:${flutterPort}`,
    },
  });

  upstream.on('upgrade', (response, upstreamSocket, upstreamHead) => {
    socket.write(
      `HTTP/${response.httpVersion} ${response.statusCode} ${response.statusMessage}\r\n`,
    );
    for (const [name, value] of Object.entries(response.headers)) {
      if (Array.isArray(value)) {
        for (const item of value) socket.write(`${name}: ${item}\r\n`);
      } else if (value !== undefined) {
        socket.write(`${name}: ${value}\r\n`);
      }
    }
    socket.write('\r\n');
    if (head.length > 0) upstreamSocket.write(head);
    if (upstreamHead.length > 0) socket.write(upstreamHead);
    upstreamSocket.pipe(socket);
    socket.pipe(upstreamSocket);
  });
  upstream.on('response', (response) => {
    socket.end(
      `HTTP/${response.httpVersion} ${response.statusCode} ${response.statusMessage}\r\nConnection: close\r\n\r\n`,
    );
  });
  upstream.on('error', () => socket.destroy());
  upstream.end();
}

async function handle(request, response) {
  try {
    const origin = request.headers.origin;
    if (allowedWebOrigins.has(origin)) {
      response.setHeader('Access-Control-Allow-Origin', origin);
      response.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
      response.setHeader('Access-Control-Allow-Headers', 'Content-Type, Accept');
      response.setHeader('Access-Control-Expose-Headers', 'x-camera-filename');
      response.setHeader('Vary', 'Origin');
    }
    validateOrigin(request);
    if (request.method === 'OPTIONS') {
      response.writeHead(204);
      response.end();
      return;
    }
    const url = new URL(request.url, `http://${host}:${port}`);
    if (request.method === 'POST' && url.pathname === '/api/upload') {
      await uploadImage(url, request, response);
    } else if (
      request.method === 'GET' &&
      url.pathname === '/api/camera/image/list'
    ) {
      await listImages(url, response);
    } else if (
      request.method === 'GET' &&
      url.pathname === '/api/camera/image/preview'
    ) {
      await servePhotoPreview(url, response);
    } else if (url.pathname.startsWith('/api/')) {
      sendError(response, 404, 'Unknown web camera API endpoint.');
    } else {
      proxyToFlutter(request, response);
    }
  } catch (error) {
    const status = error.status ?? (error.code === 'ENOENT' ? 404 : 400);
    sendError(response, status, error.message);
  }
}

await mkdir(photoRoot, { recursive: true });
photoRoot = await realpath(photoRoot);

const handleRequest = (request, response) => {
  void handle(request, response).catch((error) => {
    console.error('[web camera API] Request failed:', error);
    if (!response.headersSent) {
      sendError(response, 500, 'Internal web camera API error.');
    } else {
      response.destroy(error);
    }
  });
};

const server = createServer(handleRequest);

server.on('upgrade', proxyWebSocket);
server.listen(port, host, () => {
  console.log(`Web camera API listening at http://${host}:${port}`);
  console.log(`Flutter web server proxy target: http://${host}:${flutterPort}`);
  console.log(`Web camera photos are stored under ${photoRoot}`);
});

const localhostServer = createServer(handleRequest);
localhostServer.on('upgrade', proxyWebSocket);
localhostServer.on('error', (error) => {
  console.warn(`[web camera API] IPv6 localhost listener unavailable: ${error.message}`);
});
localhostServer.listen(port, '::1', () => {
  console.log(`Web camera API also listening at http://[::1]:${port}`);
});
