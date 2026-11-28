import { Camera } from './gphoto2/build/camera.js';

let camera;
let photosDirectoryHandle;

function openPhotosHandleDatabase() {
  return new Promise((resolve, reject) => {
    const request = indexedDB.open('papyrus-photobox-files', 1);
    request.onupgradeneeded = () => {
      request.result.createObjectStore('handles');
    };
    request.onsuccess = () => resolve(request.result);
    request.onerror = () => reject(request.error);
  });
}

async function loadPhotosDirectoryHandle() {
  if (photosDirectoryHandle) return photosDirectoryHandle;
  const database = await openPhotosHandleDatabase();
  try {
    photosDirectoryHandle = await new Promise((resolve, reject) => {
      const request = database
        .transaction('handles', 'readonly')
        .objectStore('handles')
        .get('photos-directory');
      request.onsuccess = () => resolve(request.result);
      request.onerror = () => reject(request.error);
    });
    return photosDirectoryHandle;
  } finally {
    database.close();
  }
}

async function savePhotosDirectoryHandle(handle) {
  const database = await openPhotosHandleDatabase();
  try {
    await new Promise((resolve, reject) => {
      const transaction = database.transaction('handles', 'readwrite');
      transaction.objectStore('handles').put(handle, 'photos-directory');
      transaction.oncomplete = resolve;
      transaction.onerror = () => reject(transaction.error);
      transaction.onabort = () => reject(transaction.error);
    });
  } finally {
    database.close();
  }
}

async function requirePhotosDirectoryHandle() {
  const handle = await loadPhotosDirectoryHandle();
  if (!handle) {
    throw new Error('Choose a local Photos Path folder first.');
  }
  const permission = await handle.queryPermission({ mode: 'readwrite' });
  if (permission !== 'granted') {
    throw new Error(
      'The browser needs folder access again. Use Browse to select the local folder.',
    );
  }
  return handle;
}

async function getPhotoDestinationDirectory(path) {
  const rootHandle = await requirePhotosDirectoryHandle();
  const segments = path.replaceAll('\\', '/').split('/');
  if (
    !path ||
    segments.some((segment) => !segment || segment === '.' || segment === '..')
  ) {
    throw new Error('Photo path is invalid.');
  }
  if (segments[0] === rootHandle.name) segments.shift();

  let directory = rootHandle;
  for (const segment of segments) {
    directory = await directory.getDirectoryHandle(segment, { create: true });
  }
  return directory;
}

async function blobToBase64(image) {
  const bytes = new Uint8Array(await image.arrayBuffer());
  let binary = '';
  const chunkSize = 0x8000;
  for (let offset = 0; offset < bytes.length; offset += chunkSize) {
    binary += String.fromCharCode(...bytes.subarray(offset, offset + chunkSize));
  }
  return btoa(binary);
}

window.webGPhoto2 = {
  async connect() {
    if (!navigator.usb) {
      throw new Error('WebUSB is unavailable. Use Chrome or Edge in a secure context (HTTPS or localhost).');
    }
    if (!globalThis.crossOriginIsolated) {
      throw new Error('This site must enable cross-origin isolation (COOP and COEP headers) for the web-gphoto2 runtime.');
    }
    await Camera.showPicker();
    const selectedCamera = new Camera();
    try {
      await selectedCamera.connect();
      camera = selectedCamera;
    } catch (error) {
      const message = error instanceof Error ? error.message : String(error);
      if (/access denied|securityerror/i.test(message)) {
        throw new Error(
          'The browser found the camera but could not open its USB interface. '
            + 'Close other camera apps (including gphoto2, Photobox, and the '
            + 'file manager), unplug and reconnect the camera, then try again. '
            + (navigator.userAgent.includes('Linux')
              ? 'On Linux, check that your user has USB device access (udev '
                  + 'rules) and that no process has claimed the camera.'
              : 'Check the browser or operating system USB permission.'),
        );
      }
      throw error;
    }
  },
  async captureImage() {
    if (!camera) throw new Error('Connect a camera before capturing.');
    const image = await camera.captureImageAsFile();
    return { base64: await blobToBase64(image), filename: image.name };
  },
  async capturePreview() {
    if (!camera) throw new Error('Connect a camera before requesting preview.');
    return { base64: await blobToBase64(await camera.capturePreviewAsBlob()) };
  },
  async choosePhotosDirectory() {
    if (typeof window.showDirectoryPicker !== 'function') {
      throw new Error(
        'Local folder selection requires Chrome or Edge with File System Access API support.',
      );
    }
    const selectedDirectory = await window.showDirectoryPicker({ mode: 'readwrite' });
    const permission = await selectedDirectory.requestPermission({ mode: 'readwrite' });
    if (permission !== 'granted') {
      throw new Error('Write access to the selected folder was not granted.');
    }
    photosDirectoryHandle = selectedDirectory;
    await savePhotosDirectoryHandle(selectedDirectory);
    return { name: selectedDirectory.name };
  },
  async savePhotoLocally(path, filename, encodedBytes) {
    if (!filename || /[\\/\0]/.test(filename)) {
      throw new Error('Photo filename is invalid.');
    }
    const directory = await getPhotoDestinationDirectory(path);
    const file = await directory.getFileHandle(filename, { create: true });
    const writable = await file.createWritable();
    const binary = atob(encodedBytes);
    const bytes = new Uint8Array(binary.length);
    for (let index = 0; index < binary.length; index += 1) {
      bytes[index] = binary.charCodeAt(index);
    }
    await writable.write(bytes);
    await writable.close();
  },
  async disconnect() {
    await camera?.disconnect();
    camera = undefined;
  },
};
