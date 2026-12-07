import sharp from 'sharp';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const source = path.join(root, 'public', 'icon-source.svg');
const outputs = [
  ['apple-touch-icon.png', 180],
  ['icon-192.png', 192],
  ['icon-512.png', 512],
];

for (const [name, size] of outputs) {
  await sharp(source, { density: 192 })
    .resize(size, size, { fit: 'contain' })
    .png()
    .toFile(path.join(root, 'public', name));
  console.log(`Generated public/${name} (${size}x${size})`);
}
