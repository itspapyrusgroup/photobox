import { execFileSync, spawn } from 'node:child_process';
import { access, mkdir } from 'node:fs/promises';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const buildDir = join(root, 'build', 'edsdk-native');
const windows = process.platform === 'win32';
const executable = join(
  buildDir,
  windows ? 'Release/papyrus_edsdk_bridge.exe' : 'papyrus_edsdk_bridge',
);

function run(command, args) {
  return new Promise((resolvePromise, reject) => {
    const child = spawn(command, args, {
      cwd: root,
      stdio: 'inherit',
      shell: false,
    });
    child.once('error', reject);
    child.once('exit', (code) => {
      if (code === 0) resolvePromise();
      else reject(new Error(`${command} exited with code ${code ?? 'unknown'}`));
    });
  });
}

async function findCMake() {
  try {
    const found = execFileSync('where.exe', ['cmake'], {
      encoding: 'utf8',
      stdio: ['ignore', 'pipe', 'ignore'],
    }).split(/\r?\n/).find((line) => line.trim());
    if (found) return found.trim();
  } catch {
    // CMake may be bundled with Visual Studio rather than on PATH.
  }

  const programFilesX86 = process.env['ProgramFiles(x86)'] ?? 'C:\\Program Files (x86)';
  const vswhere = join(
    programFilesX86,
    'Microsoft Visual Studio',
    'Installer',
    'vswhere.exe',
  );
  try {
    const installationPath = execFileSync(
      vswhere,
      [
        '-latest',
        '-products', '*',
        '-requires', 'Microsoft.VisualStudio.Component.VC.CMake.Project',
        '-property', 'installationPath',
      ],
      { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] },
    ).trim();
    if (installationPath) {
      const bundledCMake = join(
        installationPath,
        'Common7', 'IDE', 'CommonExtensions', 'Microsoft', 'CMake', 'CMake',
        'bin', 'cmake.exe',
      );
      await access(bundledCMake);
      return bundledCMake;
    }
  } catch {
    // Report a clear setup message below.
  }
  throw new Error(
    'CMake was not found. Add CMake to PATH or install the CMake tools for Visual Studio.',
  );
}

if (process.platform !== 'win32' && process.platform !== 'linux') {
  throw new Error('The Canon EDSDK service supports Windows and Linux.');
}
if (process.arch !== 'x64' && !(process.platform === 'linux' && process.arch === 'arm64')) {
  throw new Error('The Canon EDSDK service requires Windows x64 or Linux x64/ARM64.');
}

await mkdir(buildDir, { recursive: true });
const cmake = windows ? await findCMake() : 'cmake';
await run(cmake, [
  '-S', join(root, 'edsdk'),
  '-B', buildDir,
  '-DCMAKE_BUILD_TYPE=Release',
]);
await run(cmake, ['--build', buildDir, '--config', 'Release', '--parallel']);

const service = spawn(executable, [], {
  cwd: root,
  stdio: 'inherit',
});

let stopping = false;
const stop = (signal) => {
  if (stopping) return;
  stopping = true;
  service.kill(signal);
};

process.on('SIGINT', () => stop('SIGINT'));
process.on('SIGTERM', () => stop('SIGTERM'));
service.once('error', (error) => {
  console.error(`[Canon EDSDK] ${error.message}`);
  process.exitCode = 1;
});
service.once('exit', (code, signal) => {
  if (!stopping && code !== 0) {
    console.error(`[Canon EDSDK] stopped (${code ?? signal ?? 'unknown'}).`);
    process.exitCode = code ?? 1;
  }
});

console.log('Canon EDSDK API is running on http://127.0.0.1:8083.');
