void block(float x, float y, float z, float w, float h, float d, int c) {
  pushMatrix();
  translate(x, y, z);
  fill(c);
  box(w, h, d);
  popMatrix();
}

void oval3D(float x, float y, float z, float sx, float sy, float sz, int c) {
  pushMatrix();
  translate(x, y, z);
  scale(sx, sy, sz);
  fill(c);
  sphere(1);
  popMatrix();
}

void rock(float x, float y, float z, float sx, float sy, float sz) {
  pushMatrix();
  translate(x, y, z);
  scale(sx, sy, sz);
  shape(rockShape);
  popMatrix();
}

void face(PImage t, float ax, float ay, float az, float bx, float by, float bz,
          float cx, float cy, float cz, float dx, float dy, float dz, float u, float v) {
  beginShape(QUADS);
  texture(t);
  vertex(ax, ay, az, 0, 0);
  vertex(bx, by, bz, u, 0);
  vertex(cx, cy, cz, u, v);
  vertex(dx, dy, dz, 0, v);
  endShape();
}

void texBox(float x, float y, float z, float w, float h, float d, PImage t) {
  float a = w / 2, b = h / 2, c = d / 2;
  pushMatrix();
  translate(x, y, z);
  fill(255);
  face(t, -a, -b, c, a, -b, c, a, b, c, -a, b, c, w / 120, h / 120);
  face(t, -a, -b, -c, -a, -b, c, -a, b, c, -a, b, -c, d / 120, h / 120);
  face(t, a, -b, c, a, -b, -c, a, b, -c, a, b, c, d / 120, h / 120);
  face(t, -a, -b, -c, a, -b, -c, a, -b, c, -a, -b, c, w / 120, d / 120);
  popMatrix();
}

void log3D(float x, float y, float z, float r, float len) {
  pushMatrix();
  translate(x, y, z);
  fill(255);
  beginShape(QUAD_STRIP);
  texture(woodTex);
  for (int i = 0; i <= 12; i++) {
    float a = TWO_PI * i / 12;
    normal(0, cos(a), sin(a));
    vertex(-len / 2, cos(a) * r, sin(a) * r, 0, i / 12.0);
    vertex(len / 2, cos(a) * r, sin(a) * r, 1, i / 12.0);
  }
  endShape();
  oval3D(-len / 2, 0, 0, 3, r, r, color(205, 165, 110));
  oval3D(len / 2, 0, 0, 3, r, r, color(205, 165, 110));
  popMatrix();
}

// Kaki/lengan dua ruas dengan sendi yang menekuk.
void limb(float x, float y, float z, float hip, float knee, float len, float r, int c1, int c2) {
  pushMatrix();
  translate(x, y, z);
  rotateX(hip);
  oval3D(0, len / 2, 0, r, len / 2 + 3, r, c1);
  translate(0, len, 0);
  rotateX(knee);
  oval3D(0, len / 2, 0, r * 0.85, len / 2 + 3, r * 0.85, c2);
  popMatrix();
}
