import {linkProgram} from './gpu.js';

export function createRenderer(canvas, vertex, fragment) {
  const gl = canvas.getContext('webgl2', {alpha: false, antialias: false, preserveDrawingBuffer: false});
  if (!gl) throw Error('This observatory needs WebGL 2. Enable hardware acceleration and reload.');
  const program = linkProgram(gl, vertex, fragment);
  gl.useProgram(program);
  const block = gl.getUniformBlockIndex(program, 'Frame');
  const buffer = gl.createBuffer();
  gl.bindBuffer(gl.UNIFORM_BUFFER, buffer);
  const frame = new Float32Array(32);
  gl.bufferData(gl.UNIFORM_BUFFER, frame.byteLength, gl.DYNAMIC_DRAW);
  gl.bindBufferBase(gl.UNIFORM_BUFFER, 0, buffer);
  gl.uniformBlockBinding(program, block, 0);
  const texture = gl.createTexture();
  gl.bindTexture(gl.TEXTURE_2D, texture);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.REPEAT);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
  gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, true);
  gl.pixelStorei(gl.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl.NONE);

  function load(world, image, index) {
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, image);
    [...world.palette, world.haze].forEach((hex, i) => {
      const rgb = hex.match(/../g).map(value => parseInt(value, 16) / 255);
      frame.set([...rgb, 1], 8 + i * 4);
    });
    frame.set([world.family, index, image.width, image.height], 28);
  }
  function draw(view) {
    gl.viewport(0, 0, canvas.width, canvas.height);
    frame.set([canvas.width / canvas.height, view.zoom, view.yaw, view.pitch,
               view.sun, view.ring, view.sensor, Number(view.map)]);
    gl.bufferSubData(gl.UNIFORM_BUFFER, 0, frame);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
  }
  return {load, draw};
}
