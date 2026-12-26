final float MAGNET_RANGE = 1100;         // jarak tarik magnet
final float COIN_FLY_TIME = 0.35;        // lama koin terbang ke pemain (detik)

class Coin {
  float x, z, h;
  float startX, startZ, startH, flyT;
  boolean flying;
  Coin(int l, float zPos, float height) { x = LANE_X[l]; z = zPos; h = height; }

  void launch() {
    flying = true;
    flyT = 0;
    startX = x;
    startZ = z;
    startH = h;
  }

  // Terbang melengkung ke badan pemain. true = sudah sampai.
  boolean fly(float dt) {
    flyT = min(1, flyT + dt / COIN_FLY_TIME);
    float k = flyT * flyT;
    float chest = (slideT > 0 ? 30 : 65) + jumpY;
    x = lerp(startX, playerX, k);
    z = lerp(startZ, 0, k);
    h = lerp(startH, chest, k) + sin(PI * flyT) * 90;
    return flyT >= 1;
  }
}

void updateCoins(float move, float dt) {
  for (int i = coins.size() - 1; i >= 0; i--) {
    Coin c = coins.get(i);
    if (!c.flying) {
      c.z += move;
      if (magnetT > 0 && c.z > -MAGNET_RANGE && c.z < 100) c.launch();
    }
    boolean got;
    if (c.flying) {
      got = c.fly(dt);
    } else {
      got = abs(c.z) < 45 && abs(playerX - c.x) < 70 &&
            abs((slideT > 0 ? 30 : 55) + jumpY - c.h) < 55;
    }
    if (got) score += 5 * multiplier();
    if (got || c.z > 400) coins.remove(i);
  }
}

void drawCoins() {
  for (Coin c : coins) {
    pushMatrix();
    translate(c.x, -c.h, c.z);
    rotateY(millis() * (c.flying ? 0.02 : 0.005));
    oval3D(0, 0, 0, 17, 17, 5, color(255, 205, 0));
    popMatrix();
  }
}
