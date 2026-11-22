import { cp, mkdir, readFile, writeFile } from 'node:fs/promises';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = dirname(dirname(fileURLToPath(import.meta.url)));
const packageJsonPath = join(root, 'node_modules', 'web-gphoto2', 'package.json');
const packageJson = JSON.parse(await readFile(packageJsonPath, 'utf8'));
const source = join(root, 'node_modules', 'web-gphoto2', 'build');
const target = join(root, 'web', 'gphoto2', 'build');

await mkdir(target, { recursive: true });
await cp(source, target, { recursive: true });
await writeFile(
  join(root, 'web', 'gphoto2', 'LICENSE'),
  await readFile(join(root, 'node_modules', 'web-gphoto2', 'LICENSE')),
);
console.log(`Copied web-gphoto2 ${packageJson.version} runtime into web/gphoto2/build.`);
