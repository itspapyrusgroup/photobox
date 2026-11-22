import { Camera } from './gphoto2/build/camera.js';

let camera;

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
  isSupported: () => Boolean(navigator.usb && globalThis.crossOriginIsolated),
  async connect() {
    if (!navigator.usb) {
      throw new Error('WebUSB is unavailable. Use a supported version of Chrome or Edge over HTTPS.');
    }
    if (!globalThis.crossOriginIsolated) {
      throw new Error('This site must enable cross-origin isolation for the camera runtime.');
    }
    await Camera.showPicker();
    camera = new Camera();
    await camera.connect();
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
  async disconnect() {
    await camera?.disconnect();
    camera = undefined;
  },
};
