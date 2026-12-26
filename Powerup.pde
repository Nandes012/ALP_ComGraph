final int P_MAGNET = 0, P_DOUBLE = 1, P_SHIELD = 2, P_LIFE = 3;

class PowerUp {
  int lane, type;
  float z;
  PowerUp(int l, int t) { lane = l; type = t; z = -3100; }
}

void updatePowerUps(float move) {
  for (int i = powerups.size() - 1; i >= 0; i--) {
    PowerUp p = powerups.get(i);
    p.z += move;
    boolean got = abs(p.z) < 55 && abs(playerX - LANE_X[p.lane]) < 75 && jumpY < 110;
    if (got) collect(p.type);
    if (got || p.z > 400) powerups.remove(i);
  }
}

int multiplier() {
  return doubleT > 0 ? 2 : 1;
}

void collect(int type) {
  if (type == P_MAGNET) {
    magnetT = 10;
    showMsg("Magnet koin! 10 detik");
  } else if (type == P_DOUBLE) {
    doubleT = 15;
    showMsg("Skor 2X! 15 detik");
  } else if (type == P_SHIELD) {
    shieldT = 20;
    showMsg("Perisai aktif! 20 detik");
  } else if (lives < 3) {
    lives++;
    showMsg("Nyawa +1");
  } else {
    score += 200;
    showMsg("Nyawa penuh: skor +200");
  }
}

// Logo power-up, dipakai di jalan dan di HUD.
void drawIcon(int type, float x, float y, float s) {
  pushMatrix();
  translate(x, y, 0);
  fill(255);
  circle(0, 0, s);
  translate(0, 0, 1);
  if (type == P_MAGNET) {
    fill(220, 40, 45);
    arc(0, 0, s * 0.66, s * 0.66, 0, PI);
    rect(-s * 0.33, -s * 0.24, s * 0.2, s * 0.25);
    rect(s * 0.13, -s * 0.24, s * 0.2, s * 0.25);
    translate(0, 0, 1);
    fill(255);
    arc(0, 0, s * 0.26, s * 0.26, 0, PI);
    fill(130);
    rect(-s * 0.33, -s * 0.34, s * 0.2, s * 0.11);
    rect(s * 0.13, -s * 0.34, s * 0.2, s * 0.11);
  } else if (type == P_DOUBLE) {
    fill(255, 150, 20);
    circle(0, 0, s * 0.85);
    translate(0, 0, 1);
    label("2X", 0, -s * 0.04, int(s * 0.45), color(255));
  } else if (type == P_SHIELD) {
    fill(35, 110, 220);
    beginShape();
    vertex(0, -s * 0.38);
    vertex(s * 0.32, -s * 0.25);
    vertex(s * 0.26, s * 0.14);
    vertex(0, s * 0.4);
    vertex(-s * 0.26, s * 0.14);
    vertex(-s * 0.32, -s * 0.25);
    endShape(CLOSE);
    translate(0, 0, 1);
    fill(150, 210, 255);
    triangle(0, -s * 0.26, 0, s * 0.27, -s * 0.2, -s * 0.16);
  } else {
    fill(230, 40, 60);
    circle(-s * 0.17, -s * 0.1, s * 0.38);
    circle(s * 0.17, -s * 0.1, s * 0.38);
    triangle(-s * 0.35, -s * 0.03, s * 0.35, -s * 0.03, 0, s * 0.37);
    translate(0, 0, 1);
    label("+1", 0, -s * 0.04, int(s * 0.3), color(255));
  }
  popMatrix();
}

void drawPowerUps() {
  noLights();
  for (PowerUp p : powerups) {
    pushMatrix();
    translate(LANE_X[p.lane], -65 + sin(millis() * 0.006) * 8, p.z);
    drawIcon(p.type, 0, 0, 70);
    popMatrix();
  }
  // Gelembung perisai, berkedip saat hampir habis.
  if (shieldT > 3 || (shieldT > 0 && millis() / 150 % 2 == 0)) {
    oval3D(playerX, -65 - jumpY, 0, 58, slideT > 0 ? 50 : 80, 55, color(80, 180, 255, 70));
  }
}
