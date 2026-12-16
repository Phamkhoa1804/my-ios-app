import { copyFile, mkdir } from 'node:fs/promises';
import { resolve } from 'node:path';

const root = resolve(import.meta.dirname, '..');
const webDir = resolve(root, 'www');
const assets = [
  'index.html',
  'manifest.webmanifest',
  'service-worker.js',
  'app-icon.svg',
  'apple-touch-icon.png',
  'logo_kr_khoareal_led.svg'
];

await mkdir(webDir, { recursive: true });
await Promise.all(assets.map(file => copyFile(resolve(root, file), resolve(webDir, file))));
console.log(`Prepared ${assets.length} app files in www/`);
