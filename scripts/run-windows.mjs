import { execFileSync, spawn } from 'node:child_process';
import { once } from 'node:events';
import { resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
if (process.platform !== 'win32') {
  throw new Error('This launcher is for the Windows desktop app.');
}

function findOnPath(command) {
  try {
    return execFileSync('where.exe', [command], {
      encoding: 'utf8',
      stdio: ['ignore', 'pipe', 'ignore'],
    }).split(/\r?\n/).find((line) => line.trim())?.trim();
  } catch {
    return undefined;
  }
}

const fvmPath = findOnPath('fvm');
const flutterPath = fvmPath ? undefined : findOnPath('flutter');
if (!fvmPath && !flutterPath) {
  throw new Error('Neither FVM nor Flutter was found in PATH. Install Flutter or add it to PATH.');
}

const command = fvmPath
  ? 'fvm flutter run -d windows'
  : 'flutter run -d windows';
const flutter = spawn(
  process.env.ComSpec ?? 'cmd.exe',
  ['/d', '/c', command],
  { cwd: root, stdio: 'inherit', windowsHide: false },
);
const [code] = await once(flutter, 'exit');
if (code !== 0) process.exitCode = code ?? 1;
