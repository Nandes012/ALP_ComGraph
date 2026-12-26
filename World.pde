void updateCamera(float dt) {
  camX = lerp(camX, playerX * 0.65, smoothing(7, dt));
  camY = lerp(camY, jumpY * 0.35, smoothing(7, dt));
}

// Tekstur dibuat lewat kode, jadi tidak perlu file gambar.
PImage makeTex(int base, int kind) {
  PImage img = createImage(256, 256, RGB);
  img.loadPixels();
  for (int y = 0; y < 256; y++) {
    for (int x = 0; x < 256; x++) {
      float n = random(-18, 18);
      int c = color(red(base) + n, green(base) + n, blue(base) + n);
      if (kind == 0) {
        if (y < 128 && ((x >= 88 && x < 93) || (x >= 163 && x < 168))) c = color(245, 225, 180);
        if (x < 8 || x > 247) c = color(74, 58, 46);
      }
      if (kind == 1 && abs(noise(x * 0.04, y * 0.04) - 0.5) < 0.012) c = color(65);
      if (kind == 2 && (y % 32 < 4 || (x + (y / 32 % 2) * 32) % 64 < 4)) c = color(216, 203, 184);
      if (kind == 3 && (y + sin(x * 0.05) * 5 + 14) % 14 < 2) c = color(80, 48, 24);
      img.pixels[y * 256 + x] = c;
    }
  }
  img.updatePixels();
  return img;
}

void drawTree(float x, float z, float s) {
  pushMatrix();
  translate(x, 0, z);
  scale(s);
  texBox(0, -90, 0, 24, 180, 24, woodTex);
  oval3D(0, -205, 0, 70, 88, 65, color(35, 112, 48));
  oval3D(-38, -180, 15, 48, 58, 48, color(48, 137, 55));
  oval3D(40, -185, -12, 52, 62, 50, color(29, 105, 43));
  oval3D(5, -250, 5, 48, 60, 45, color(63, 151, 65));
  popMatrix();
}

void scrollingGround(PImage t, float halfW, float y, float tileW, float tileL) {
  float z0 = -3200, z1 = 600;
  float scroll = (distance % tileL) / tileL;
  float u = halfW * 2 / tileW;
  fill(255);
  beginShape(QUADS);
  texture(t);
  vertex(-halfW, y, z0, 0, z0 / tileL - scroll);
  vertex(halfW, y, z0, u, z0 / tileL - scroll);
  vertex(halfW, y, z1, u, z1 / tileL - scroll);
  vertex(-halfW, y, z1, 0, z1 / tileL - scroll);
  endShape();
}

void drawWorld() {
  background(135, 206, 250);
  hint(ENABLE_DEPTH_TEST);
  camera(camX, -280 - camY, 460, camX, -60 - camY, -300, 0, 1, 0);
  lights();
  directionalLight(120, 120, 110, -0.4, 0.7, -0.6);
  noStroke();

  scrollingGround(grassTex, 1400, 14, 300, 300);
  scrollingGround(roadTex, 240, 4, 480, 400);

  float offset = distance % 200;
  int passed = floor(distance / 200);
  for (int i = 0; i < 17; i++) {
    float z = -2900 + i * 200 + offset;
    int id = Math.floorMod(i - passed, 12);
    float s = 0.72 + (id % 4) * 0.12;
    drawTree(-430 - (id % 3) * 45, z, s);
    drawTree(430 + ((id + 1) % 3) * 45, z - 90, s * 1.05);
  }

  for (Obstacle o : obstacles) drawObstacle(o);
  drawCoins();
  if (gateActive) {
    int blue = color(40, 90, 200);
    block(-245, -110, gateZ, 25, 220, 25, blue);
    block(245, -110, gateZ, 25, 220, 25, blue);
    block(0, -220, gateZ, 515, 55, 25, blue);
  }
  drawPlayer();
  drawPig();
  drawPowerUps();
}
