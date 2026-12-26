final int[] KIND = {0, 1, 2, 0, 1, 2};   // 0 = lompat, 1 = pindah jalur, 2 = meluncur

class Obstacle {
  int lane, type;
  float z;
  Obstacle(int l, int t) { lane = l; type = t; z = -2800; }
}

// Maksimal 2 rintangan per baris, jadi selalu ada satu jalur kosong.
void spawnRow() {
  int first = int(random(3));
  int second = (first + 1 + int(random(2))) % 3;
  int free = 3 - first - second;
  int type = int(random(KIND.length));
  obstacles.add(new Obstacle(first, type));
  if (random(1) < 0.4) obstacles.add(new Obstacle(second, int(random(KIND.length))));
  boolean arc = KIND[type] == 0 && random(1) < 0.6;
  for (int k = -2; k <= 2; k++) {
    float h = arc ? 55 + 90 * (1 - sq(k / 2.0)) : 55;
    coins.add(new Coin(arc ? first : free, -2800 + k * 110, h));
  }
  if (powerTimer <= 0) {
    powerups.add(new PowerUp(free, int(random(4))));
    powerTimer = random(8, 14);
  }
}

void updateObstacles(float move) {
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    o.z += move;
    if (safeT == 0 && abs(o.z) < 55 && abs(playerX - LANE_X[o.lane]) < 75) {
      boolean safe = (KIND[o.type] == 0 && jumpY > 60) ||
                     (KIND[o.type] == 2 && slideT > 0 && jumpY < 15);
      if (!safe) {
        if (shieldT > 0) {
          shieldT = 0;
          safeT = 0.8;
          obstacles.remove(i);
          showMsg("Perisai menyelamatkanmu!");
          continue;
        }
        String[] reasons = {"Kamu tersandung batu!", "Kamu menabrak tembok!", "Kepalamu terbentur palang!",
                            "Kamu tersandung batang kayu!", "Kamu menabrak gerobak!", "Kepalamu terbentur gapura!"};
        endGame(reasons[o.type]);
        return;
      }
    }
    if (o.z > 400) obstacles.remove(i);
  }
}

void drawObstacle(Obstacle o) {
  float x = LANE_X[o.lane];
  if (o.type == 0) {
    rock(x, -25, o.z, 56, 36, 40);
    rock(x - 22, -41, o.z + 6, 28, 22, 30);
  } else if (o.type == 1) {
    texBox(x, -90, o.z, 120, 180, 40, brickTex);
    texBox(x, -188, o.z, 130, 18, 50, rockTex);
  } else if (o.type == 2) {
    texBox(x - 62, -100, o.z, 14, 200, 14, woodTex);
    texBox(x + 62, -100, o.z, 14, 200, 14, woodTex);
    texBox(x, -135, o.z, 124, 120, 22, woodTex);
    for (int i = -1; i <= 1; i++) block(x + i * 40, -88, o.z + 12, 22, 16, 3, color(255, 200, 40));
  } else if (o.type == 3) {
    log3D(x, -26, o.z, 26, 130);
  } else if (o.type == 4) {
    texBox(x, -60, o.z, 122, 60, 60, woodTex);
    texBox(x - 27, -122, o.z, 62, 64, 52, woodTex);
    texBox(x + 34, -116, o.z, 50, 52, 48, woodTex);
    texBox(x - 8, -178, o.z, 58, 48, 46, woodTex);
    for (int s = -1; s <= 1; s += 2) {
      oval3D(x + s * 45, -24, o.z + 34, 24, 24, 6, color(45, 32, 24));
      oval3D(x + s * 45, -24, o.z + 41, 7, 7, 3, color(160, 160, 160));
    }
  } else {
    texBox(x - 64, -100, o.z, 18, 200, 30, rockTex);
    texBox(x + 64, -100, o.z, 18, 200, 30, rockTex);
    texBox(x, -135, o.z, 146, 120, 34, rockTex);
    for (int i = -2; i <= 2; i++) oval3D(x + i * 27, -82, o.z + 18, 9, 12 + abs(i) * 3, 4, color(55, 125, 50));
  }
}
