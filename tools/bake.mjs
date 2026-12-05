import { chromium } from 'playwright';
import { readFile, mkdir, writeFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import path from 'node:path';
import { linkProgram } from '../docs/gpu.js';

import { createRenderer } from '../docs/renderer.js';

const root = fileURLToPath(new URL('../', import.meta.url));
const assets = path.join(root, 'docs/assets');
const worlds = JSON.parse(await readFile(path.join(assets, 'worlds.json'), 'utf8'));
const vertex = await readFile(path.join(assets, 'gpu/screen.vert'), 'utf8');
await mkdir(path.join(assets, 'surveys'), { recursive: true });
const orbit = await readFile(path.join(assets, 'gpu/orbit.frag'), 'utf8');
const browser = await chromium.launch({
  executablePath: process.env.CHROMIUM_PATH || undefined,
  args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader'],
});
try {
  const page = await browser.newPage();
  await page.setContent('<canvas width="1536" height="768"></canvas>');
  await page.addScriptTag({ content: linkProgram.toString() });
  await page.addScriptTag({ content: createRenderer.toString() });
  await page.evaluate(({vertex, orbit, worldCount}) => {
    window.sheet = document.createElement('canvas');
    sheet.width = 112 * 6;
    sheet.height = 112 * Math.ceil(worldCount / 6);
    window.portrait = document.createElement('canvas');
    portrait.width = portrait.height = 112;
    window.camera = createRenderer(portrait, vertex, orbit);
  }, {vertex, orbit, worldCount: worlds.length});
  for (const world of worlds) {
    const fragment = await readFile(path.join(root, 'build/worlds', world.slug + '.frag'), 'utf8');
    const image = await page.evaluate(({vertex, fragment}) => {
      const canvas = document.querySelector('canvas');
      const gl = canvas.getContext('webgl2', { antialias: false, preserveDrawingBuffer: true });
      if (!gl) throw Error('WebGL 2 is required for baking');
      const program = linkProgram(gl, vertex, fragment);
      gl.useProgram(program);
      gl.viewport(0, 0, canvas.width, canvas.height);
      gl.disable(gl.DITHER);
      gl.drawArrays(gl.TRIANGLES, 0, 3);
      const png = canvas.toDataURL('image/png').split(',')[1];
      if (gl.getError() !== gl.NO_ERROR) throw Error('WebGL error while baking');
      gl.deleteProgram(program);
      return png;
    }, {vertex, fragment});
    await writeFile(path.join(assets, 'surveys', world.slug + '.png'), Buffer.from(image, 'base64'));
    await page.evaluate(async ({world, image, index}) => {
      const map = new Image();
      map.src = 'data:image/png;base64,' + image;
      await map.decode();
      camera.load(world, map, 0);
      camera.draw({zoom: 1.18, yaw: 0.3, pitch: 0.1, sun: -0.8, ring: 0, sensor: 0, map: false});
      sheet.getContext('2d').drawImage(portrait, (index % 6) * 112, Math.floor(index / 6) * 112);
    }, {world, image, index: worlds.indexOf(world)});
    console.log('Baked', world.name);
  }
  const sheet = await page.evaluate(() => window.sheet.toDataURL().split(',')[1]);
  await writeFile(path.join(assets, 'portraits.png'), Buffer.from(sheet, 'base64'));
} finally {
  await browser.close();
}
