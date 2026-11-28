import { createServer } from "node:http";
import { readFile, stat } from "node:fs/promises";
import { dirname, extname, isAbsolute, join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const scriptDir = dirname(fileURLToPath(import.meta.url));
const candidates = [
  resolve(scriptDir, "build", "web"), // script in project root
  scriptDir, // script placed alongside build/web/index.html
  resolve(process.cwd(), "build", "web"),
  resolve(process.cwd(), "web"), // script in the build directory
];
let root;
for (const candidate of candidates) {
  try {
    if ((await stat(join(candidate, "index.html"))).isFile()) {
      root = candidate;
      break;
    }
  } catch {
    // Try the next common build/web layout.
  }
}
if (!root) {
  throw new Error(
    "Cannot find index.html. Put server-web.mjs in the project, build, or build/web folder.",
  );
}
const types = {
  ".html": "text/html",
  ".js": "text/javascript",
  ".mjs": "text/javascript",
  ".json": "application/json",
  ".wasm": "application/wasm",
  ".css": "text/css",
  ".png": "image/png",
  ".svg": "image/svg+xml",
};

createServer(async (req, res) => {
  res.setHeader("Cross-Origin-Opener-Policy", "same-origin");
  res.setHeader("Cross-Origin-Embedder-Policy", "require-corp");

  try {
    const pathname = decodeURIComponent(new URL(req.url, "http://localhost").pathname);
    const file = resolve(root, `.${pathname === "/" ? "/index.html" : pathname}`);
    const relativePath = relative(root, file);
    if (isAbsolute(relativePath) || relativePath.startsWith(`..${process.platform === "win32" ? "\\" : "/"}`) || relativePath === "..") {
      throw new Error("Path is outside the web build directory");
    }

    if (!(await stat(file)).isFile()) throw new Error("Not a file");

    res.setHeader(
      "Content-Type",
      types[extname(file)] ?? "application/octet-stream",
    );
    res.end(await readFile(file));
  } catch {
    res.statusCode = 404;
    res.end("Not found");
  }
}).listen(8082, "127.0.0.1", () => {
  console.log("Open http://127.0.0.1:8082");
});
