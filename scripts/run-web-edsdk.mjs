import { spawn } from 'node:child_process';
import { mkdir } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const buildDir = join(root, 'build', 'edsdk-native');
const windows = process.platform === 'win32';
const releaseMode = process.argv.includes('--release');
const executable = join(
  buildDir,
  windows ? 'Release/papyrus_edsdk_bridge.exe' : 'papyrus_edsdk_bridge',
);
const children = [];
let stopping = false;

function run(command, args, options = {}) {
  return new Promise((resolvePromise, reject) => {
    const child = spawn(command, args, {
      cwd: root,
      stdio: 'inherit',
      shell: windows,
      ...options,
    });
    child.once('error', reject);
    child.once('exit', (code) => {
      if (code === 0) resolvePromise();
      else reject(new Error(`${command} exited with code ${code ?? 'unknown'}`));
    });
  });
}

function start(command, args, label, env = process.env) {
  const child = spawn(command, args, {
    cwd: root,
    stdio: 'inherit',
    // Launch native services and Node directly so Ctrl+C terminates the
    // process that owns the port. Only FVM's Windows .cmd shim needs a shell.
    shell: windows && command === 'fvm',
    env,
  });
  children.push(child);
  child.once('error', (error) => {
    console.error(`[${label}] ${error.message}`);
    void shutdown(1);
  });
  child.once('exit', (code) => {
    if (!stopping) {
      console.error(`[${label}] stopped (${code ?? 'signal'}).`);
      void shutdown(code || 1);
    }
  });
  return child;
}

async function shutdown(code = 0) {
  if (stopping) return;
  stopping = true;
  for (const child of children) child.kill('SIGTERM');
  setTimeout(() => process.exit(code), 500).unref();
}

process.on('SIGINT', () => void shutdown(0));
process.on('SIGTERM', () => void shutdown(0));

if (process.platform !== 'win32' && process.platform !== 'linux') {
  throw new Error('The EDSDK web launcher supports Windows and Linux.');
}
if (process.arch !== 'x64' && !(process.platform === 'linux' && process.arch === 'arm64')) {
  throw new Error('EDSDK web support requires Windows x64, Linux x64, or Linux ARM64.');
}

await mkdir(buildDir, { recursive: true });
await run(process.env.FLUTTER_COMMAND || 'fvm', ['flutter', 'pub', 'get']);
await run('cmake', ['-S', join(root, 'edsdk'), '-B', buildDir, '-DCMAKE_BUILD_TYPE=Release']);
await run('cmake', ['--build', buildDir, '--config', 'Release', '--parallel']);
if (releaseMode) {
  await run(process.env.FLUTTER_COMMAND || 'fvm', [
    'flutter', 'build', 'web', '--release',
  ]);
}

start(executable, [], 'Canon EDSDK');
const appPort = releaseMode ? '8082' : '8081';
if (releaseMode) {
  start('node', [join(root, 'server-web.mjs')], 'Release web server');
} else {
  const flutter = process.env.FLUTTER_COMMAND || 'fvm';
  start(flutter, [
    'flutter', 'run', '-d', 'web-server', '--web-hostname', '127.0.0.1',
    '--web-port', appPort,
  ], 'Flutter web');
}
start(
  'node',
  [join(root, 'scripts', 'serve-camera-api.mjs')],
  'Web API',
  { ...process.env, FLUTTER_WEB_PORT: appPort },
);

console.log(
  `Open http://127.0.0.1:8080${releaseMode ? ' (release)' : ''}. Ctrl+C stops the services.`,
);
