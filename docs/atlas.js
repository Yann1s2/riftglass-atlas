import {createRenderer} from './renderer.js';

const $ = selector => document.querySelector(selector);
const sky = $('#sky');
const status = $('#status');
const radians = degrees => degrees * Math.PI / 180;
const clamp = (value, min, max) => Math.min(max, Math.max(min, value));
const motion = matchMedia('(prefers-reduced-motion: reduce)');
const state = {yaw: 0.31, pitch: 0.14, sun: radians(-46), zoom: 1, sensor: 0, map: false, ring: 0};
let paused = motion.matches;
let dirty = true;
let loaded = false;
let index = 0;
let generation = 0;
let renderer, worlds;
let pointer = null;

async function resource(url, format = 'text') {
  const response = await fetch(url);
  if (!response.ok) throw Error('Could not load ' + url + ' (' + response.status + ')');
  return response[format]();
}
function message(text = '') {
  status.textContent = text;
  status.hidden = !text;
}
function updateButtons() {
  $('#pause').textContent = paused ? 'Resume orbit' : 'Pause orbit';
  $('#pause').setAttribute('aria-pressed', String(paused));
  $('#projection').textContent = state.map ? 'Orbital view' : 'Surface map';
  $('#projection').setAttribute('aria-pressed', String(state.map));
  $('#feed').textContent = state.map ? 'Surface projection' : 'Orbital view';
  $('.hint').textContent = state.map ? 'Drag to pan' : 'Drag to orbit';
  $('#zoom').disabled = state.map;
}
function render() {
  if (!loaded) return;
  const ratio = Math.min(devicePixelRatio || 1, 1.65, 1920 / Math.max(1,sky.clientWidth));
  const width = Math.max(1, Math.round(sky.clientWidth * ratio));
  const height = Math.max(1, Math.round(sky.clientHeight * ratio));
  if (sky.width !== width || sky.height !== height) {
    sky.width = width;
    sky.height = height;
  }
  renderer.draw(state);
  const degrees = angle => Math.round(angle * 180 / Math.PI);
  const lon = ((degrees(state.yaw) + 540) % 360 + 360) % 360 - 180;
  const lat = state.map ? 0 : degrees(state.pitch);
  $('#coordinates').textContent = Math.abs(lat) + '°' + (lat < 0 ? 'S' : 'N') + '  /  ' + Math.abs(lon) + '°' + (lon < 0 ? 'W' : 'E');
  dirty = false;
}
async function selectWorld(next) {
  const request = ++generation;
  index = (next + worlds.length) % worlds.length;
  const w = worlds[index];
  loaded = false;
  message('Loading ' + w.name + '…');
  $('#capture').disabled = true;
  $('#name').textContent = w.name;
  $('#notes').textContent = w.notes;
  $('#type').textContent = w.kind + ' world' + (w.ring ? ' · Ring system' : '');
  $('#designation').textContent = 'Survey plate / ' + w.id;
  document.title = w.name + ' · Riftglass Atlas';
  for (const [i, btn] of [...$('#catalogue').children].entries()) {
    btn.setAttribute('aria-current', String(i === index));
  }
  history.replaceState(null, '', '#' + w.slug);
  try {
    const image = new Image();
    image.fetchPriority = 'high';
    image.src = 'assets/surveys/' + w.slug + '.png';
    await image.decode();
    if (request !== generation) return;
    renderer.load(w, image, index);
    Object.assign(state, {ring: w.ring, yaw: 0.31, pitch: 0.14});
    loaded = dirty = true;
    render();
    message();
    $('#capture').disabled = false;
  } catch (error) {
    if (request === generation) message('Could not load ' + w.name + '. Select its catalogue entry to retry.');
    console.error(error);
  }
}
function catalogue() {
  $('#total').textContent = worlds.length + ' surveyed worlds';
  worlds.forEach((w, i) => {
    const btn = document.createElement('button');
    btn.className = 'entry';
    btn.setAttribute('aria-label', w.name + ', ' + w.kind + ' world');
    btn.setAttribute('aria-current', String(i === index));
    const icon = document.createElement('span');
    icon.className = 'mini';
    icon.setAttribute('aria-hidden', 'true');
    const rows = Math.ceil(worlds.length / 6);
    icon.style.backgroundSize = '600% ' + rows * 100 + '%';
    icon.style.backgroundPosition = (i % 6) * 20 + '% ' + Math.floor(i / 6) * 100 / Math.max(1, rows - 1) + '%';
    const caption = document.createElement('span');
    const title = document.createElement('strong');
    title.textContent = w.name;
    const subtitle = document.createElement('small');
    subtitle.textContent = w.kind.toUpperCase();
    caption.append(title, subtitle);
    btn.append(icon, caption);
    btn.onclick = () => selectWorld(i);
    $('#catalogue').append(btn);
  });
}
function interactions() {
  $('#next').onclick = () => selectWorld(index + 1);
  $('#prev').onclick = () => selectWorld(index - 1);
  $('#pause').onclick = () => { paused = !paused; updateButtons(); };
  $('#projection').onclick = () => { state.map = !state.map; dirty = true; updateButtons(); };
  for (const btn of document.querySelectorAll('[data-channel]')) {
    btn.onclick = () => {
      state.sensor = Number(btn.dataset.channel);
      document.querySelectorAll('[data-channel]').forEach(channel => channel.setAttribute('aria-pressed', String(channel === btn)));
      dirty = true;
    };
  }
  $('#sun').oninput = event => {
    state.sun = radians(Number(event.target.value));
    $('#sun-value').value = event.target.value + '°';
    dirty = true;
  };
  $('#zoom').oninput = event => {
    state.zoom = Number(event.target.value) / 100;
    $('#zoom-value').value = state.zoom.toFixed(2) + '×';
    dirty = true;
  };
  sky.onpointerdown = e => {
    if (pointer || e.button !== 0) return;
    pointer = {id: e.pointerId, x: e.clientX, y: e.clientY};
    sky.setPointerCapture(e.pointerId);
  };
  sky.onpointermove = e => {
    if (pointer?.id !== e.pointerId) return;
    state.yaw -= (e.clientX - pointer.x) * 0.008 / state.zoom;
    if (!state.map) state.pitch = clamp(state.pitch + (e.clientY - pointer.y) * 0.008 / state.zoom, -1.55, 1.55);
    Object.assign(pointer, {x: e.clientX, y: e.clientY});
    dirty = true;
  };
  sky.onlostpointercapture = () => { pointer = null; };
  sky.onkeydown = e => {
    if (!['ArrowLeft','ArrowRight','ArrowUp','ArrowDown',' '].includes(e.key)) return;
    e.preventDefault();
    if (e.key === ' ') $('#pause').click();
    if (e.key === 'ArrowLeft') state.yaw -= 0.12;
    if (e.key === 'ArrowRight') state.yaw += 0.12;
    if (!state.map && e.key === 'ArrowUp') state.pitch = clamp(state.pitch + 0.12,-1.55,1.55);
    if (!state.map && e.key === 'ArrowDown') state.pitch = clamp(state.pitch - 0.12,-1.55,1.55);
    dirty = true;
  };
  $('#capture').onclick = () => {
    if (!loaded) return;
    render();
    const name = worlds[index].slug + '-' + ['optical','relief','thermal'][state.sensor] + '.png';
    sky.toBlob(blob => {
      if (!blob) return;
      const link = document.createElement('a');
      link.download = name;
      link.href = URL.createObjectURL(blob);
      link.click();
      setTimeout(() => URL.revokeObjectURL(link.href), 1000);
    }, 'image/png');
  };
  window.addEventListener('hashchange', () => {
    const target = worlds.findIndex(w => '#' + w.slug === location.hash);
    if (target >= 0 && target !== index) selectWorld(target);
  });
  new ResizeObserver(() => { dirty = true; }).observe(sky);
  sky.addEventListener('webglcontextlost', e => {
    e.preventDefault();
    loaded = false;
    $('#capture').disabled = true;
    message('Graphics context interrupted. Reconnecting…');
  });
  sky.addEventListener('webglcontextrestored', () => location.reload());
}
async function start() {
  const [vertex, fragment, manifest] = await Promise.all([
    resource('assets/gpu/screen.vert'), resource('assets/gpu/orbit.frag'), resource('assets/worlds.json','json'),
  ]);
  worlds = manifest;
  renderer = createRenderer(sky, vertex, fragment);
  interactions();
  updateButtons();
  await selectWorld(Math.max(0, worlds.findIndex(w => '#' + w.slug === location.hash)));
  catalogue();
  let previous = performance.now();
  function tick(now) {
    if (!paused && !pointer && loaded) {
      state.yaw += Math.min((now - previous) / 1000, 0.08) * 0.054;
      dirty = true;
    }
    if (dirty) render();
    previous = now;
    requestAnimationFrame(tick);
  }
  requestAnimationFrame(tick);
}
start().catch(error => { message(error.message); console.error(error); });
