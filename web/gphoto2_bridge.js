import { Camera } from './gphoto2/build/camera.js';

let camera;
let photosDirectoryHandle;
let mediaStream;
let mediaVideo;
let previewCanvas;
let previewCanvasContext;

const cameraSettingTerms = [
  'iso', 'aperture', 'f-number', 'shutter', 'exposure', 'whitebalance',
  'white balance', 'metering', 'imagequality', 'image quality', 'quality',
  'resolution', 'sensitivity', 'image format', 'imageformat', 'file format',
  'filetype', 'capture format', 'captureformat',
];

function getCameraSettings(config) {
  const settings = [];
  const visit = (node) => {
    if (!node) return;
    const identity = `${node.name ?? ''} ${node.label ?? ''}`.toLowerCase();
    const relevant = cameraSettingTerms.some((term) => identity.includes(term));
    if (!node.readonly && relevant && ['range', 'radio', 'menu'].includes(node.type)) {
      settings.push({
        name: node.name,
        label: node.label || node.name,
        value: String(node.value ?? ''),
        choices: node.choices ?? [],
        isRange: node.type === 'range',
        rangeMin: node.min ?? 0,
        rangeMax: node.max ?? 0,
        rangeStep: node.step ?? 0,
        rangeValue: node.type === 'range' ? node.value : 0,
      });
    }
    for (const child of Object.values(node.children ?? {})) visit(child);
  };
  visit(config);
  return settings;
}

async function connectBrowserCamera() {
  if (mediaStream && mediaVideo) return;
  if (!navigator.mediaDevices?.getUserMedia) {
    throw new Error('This browser does not support camera access. Use a current browser over HTTPS or localhost.');
  }
  mediaStream = await navigator.mediaDevices.getUserMedia({
    audio: false,
    video: { facingMode: { ideal: 'environment' }, width: { ideal: 1920 }, height: { ideal: 1080 } },
  });
  mediaVideo = document.createElement('video');
  mediaVideo.muted = true;
  mediaVideo.playsInline = true;
  mediaVideo.srcObject = mediaStream;
  await mediaVideo.play();
}

async function connectWebUsbCamera(allowPicker) {
  if (camera) return { mode: 'webusb' };

  const authorizedDevices = await navigator.usb.getDevices();
  if (authorizedDevices.length === 0) {
    if (!allowPicker) return { mode: 'needs-picker' };
    await Camera.showPicker();
  }

  const selectedCamera = new Camera();
  await selectedCamera.connect();
  camera = selectedCamera;
  return { mode: 'webusb' };
}

async function captureBrowserCameraImage() {
  if (!mediaVideo) throw new Error('Connect to a camera before capturing.');
  if (!mediaVideo.videoWidth || !mediaVideo.videoHeight) {
    await new Promise((resolve) => mediaVideo.addEventListener('loadeddata', resolve, { once: true }));
  }
  const canvas = document.createElement('canvas');
  canvas.width = mediaVideo.videoWidth;
  canvas.height = mediaVideo.videoHeight;
  canvas.getContext('2d').drawImage(mediaVideo, 0, 0);
  const blob = await new Promise((resolve, reject) => canvas.toBlob(
    (result) => result ? resolve(result) : reject(new Error('Could not capture a frame from the camera.')),
    'image/jpeg',
    0.95,
  ));
  return new File([blob], `browser-camera-${Date.now()}.jpg`, { type: 'image/jpeg' });
}

async function captureBrowserCameraPreview() {
  if (!mediaVideo) throw new Error('Connect to a camera before capturing.');
  if (!mediaVideo.videoWidth || !mediaVideo.videoHeight) {
    await new Promise((resolve) => mediaVideo.addEventListener('loadeddata', resolve, { once: true }));
  }
  const maxDimension = 960;
  const scale = Math.min(
    1,
    maxDimension / Math.max(mediaVideo.videoWidth, mediaVideo.videoHeight),
  );
  const width = Math.round(mediaVideo.videoWidth * scale);
  const height = Math.round(mediaVideo.videoHeight * scale);
  const canvas = getPreviewCanvas(width, height);
  previewCanvasContext.drawImage(mediaVideo, 0, 0, width, height);
  return new Promise((resolve, reject) => canvas.toBlob(
    (result) => result ? resolve(result) : reject(new Error('Could not capture a preview frame.')),
    'image/jpeg',
    0.72,
  ));
}

function getPreviewCanvas(width, height) {
  if (!previewCanvas) {
    previewCanvas = document.createElement('canvas');
    previewCanvasContext = previewCanvas.getContext('2d', { alpha: false });
  }
  if (previewCanvas.width !== width || previewCanvas.height !== height) {
    previewCanvas.width = width;
    previewCanvas.height = height;
  }
  return previewCanvas;
}

async function resizePreviewBlob(image) {
  const bitmap = await createImageBitmap(image);
  try {
    const maxDimension = 960;
    const scale = Math.min(
      1,
      maxDimension / Math.max(bitmap.width, bitmap.height),
    );
    const width = Math.round(bitmap.width * scale);
    const height = Math.round(bitmap.height * scale);
    const canvas = getPreviewCanvas(width, height);
    previewCanvasContext.drawImage(bitmap, 0, 0, width, height);
    return await new Promise((resolve, reject) => canvas.toBlob(
      (result) => result ? resolve(result) : reject(new Error('Could not resize a preview frame.')),
      'image/jpeg',
      0.76,
    ));
  } finally {
    bitmap.close();
  }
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

window.webGPhoto2 = {
  async connect() {
    if (!navigator.usb || !globalThis.crossOriginIsolated) {
      await connectBrowserCamera();
      return { mode: 'browser' };
    }
    return connectWebUsbCamera(false);
  },
  async connectWithPicker() {
    if (!navigator.usb || !globalThis.crossOriginIsolated) {
      await connectBrowserCamera();
      return { mode: 'browser' };
    }
    try {
      return await connectWebUsbCamera(true);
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
    const image = camera
      ? await camera.captureImageAsFile()
      : await captureBrowserCameraImage();
    return { base64: await blobToBase64(image), filename: image.name };
  },
  async capturePreview() {
    const image = camera
      ? await resizePreviewBlob(await camera.capturePreviewAsBlob())
      : await captureBrowserCameraPreview();
    return new Uint8Array(await image.arrayBuffer());
  },
  async getCameraSettings() {
    if (!camera) return JSON.stringify([]);
    return JSON.stringify(getCameraSettings(await camera.getConfig()));
  },
  async setCameraSetting(name, value) {
    if (!camera) throw new Error('Camera settings require a WebUSB connected DSLR.');
    await camera.setConfigValue(name, value);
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
    mediaStream?.getTracks().forEach((track) => track.stop());
    mediaStream = undefined;
    mediaVideo = undefined;
  },
};
