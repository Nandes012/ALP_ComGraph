void updatePig(float dt) {
  trail.add(new float[] {elapsed, playerX, jumpY, slideT > 0 ? 1 : 0});
  float t = elapsed - PIG_DELAY;
  while (trail.size() > 2 && trail.get(1)[0] <= t) trail.remove(0);
  float[] a = trail.get(0);
  float[] b = trail.get(min(1, trail.size() - 1));
  float k = b[0] > a[0] ? constrain((t - a[0]) / (b[0] - a[0]), 0, 1) : 0;

  float oldX = pigX;
  pigX = lerp(a[1], b[1], k);
  pigY = lerp(a[2], b[2], k);
  float side = constrain((pigX - oldX) / max(dt, 0.001) / 900, -1, 1);
  pigLean = lerp(pigLean, side, smoothing(14, dt));
  pigAirB = lerp(pigAirB, pigY > 0 ? 1 : 0, smoothing(15, dt));
  pigSlideB = lerp(pigSlideB, a[3] == 1 && pigY == 0 ? 1 : 0, smoothing(15, dt));
  pigZ = lerp(pigZ, 105 + lives * 32, smoothing(5, dt));
}

void drawPig() {
  float g = runPhase * 0.95;
  float run = (1 - pigAirB) * (1 - pigSlideB);

  pushMatrix();
  translate(pigX, -pigY - abs(sin(g)) * 8 * run, pigZ);
  scale(PIG_SIZE);
  rotateY(-0.3 * pigLean);
  rotateZ(0.25 * pigLean);
  rotateX(sin(g * 2) * 0.07 * run + 0.12 * pigAirB);
  scale(1 + 0.1 * pigSlideB, 1 - 0.38 * pigSlideB, 1);

  for (int i = 0; i < 4; i++) {
    float x = i % 2 == 0 ? -27 : 27;
    float z = i < 2 ? -32 : 32;
    float ph = g + (i < 2 ? 0 : PI) + (i % 2) * 0.6;
    float hip = lerp(sin(ph) * 0.85, i < 2 ? -0.9 : 0.9, pigAirB);
    float knee = lerp(0.1 + max(0, -cos(ph)) * 1.1, 0.7, pigAirB);
    limb(x, -48, z, hip, knee, 21, 10, color(190, 112, 119), color(115, 65, 58));
  }
  oval3D(0, -72, 0, 48, 39, 66, color(205, 137, 145));
  oval3D(0, -85, -48, 38, 35, 38, color(224, 157, 163));
  for (int d = -1; d <= 1; d += 2) {
    oval3D(d * 25, -118 + sin(g * 2) * 4, -55, 12, 23, 9, color(197, 111, 124));
    oval3D(d * 17, -93, -80, 5, 6, 4, color(35, 25, 24));
    oval3D(d * 9, -78, -93, 3.5, 5, 2, color(105, 54, 59));
  }
  oval3D(0, -77, -80, 25, 17, 12, color(238, 158, 166));
  oval3D(sin(g * 2) * 6, -82, 68, 6, 6, 14, color(190, 112, 119));
  popMatrix();
}
