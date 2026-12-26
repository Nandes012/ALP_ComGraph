void act(String a) {
  if (state != PLAY) return;
  if (a.equals("left") || a.equals("right")) {
    int next = constrain(lane + (a.equals("left") ? -1 : 1), 0, 2);
    if (next != lane) {
      laneFrom = playerX;
      lane = next;
      laneT = 0;
    }
  }
  if (a.equals("up")) {
    if (jumpY == 0) { jumpV = 600; slideT = 0; }
    else buffered = "up";
  }
  if (a.equals("down")) {
    if (jumpY > 0) { jumpV = -900; buffered = "down"; }
    else slideT = 0.7;
  }
}

void movePlayer(float dt) {
  laneT = min(1, laneT + dt / 0.2);
  playerX = lerp(laneFrom, LANE_X[lane], 1 - pow(1 - laneT, 3));

  if (jumpY > 0 || jumpV > 0) {
    jumpV -= (jumpV > 0 ? 1600 : 2100) * dt;
    jumpY = max(0, jumpY + jumpV * dt);
    if (jumpY == 0) {
      jumpV = 0;
      landT = 0.16;
      String next = buffered;
      buffered = "";
      act(next);
    }
  }
  slideT = max(0, slideT - dt);
}

void updatePlayerPose(float dt) {
  airB = lerp(airB, jumpY > 0 ? 1 : 0, smoothing(18, dt));
  slideB = lerp(slideB, slideT > 0 && jumpY == 0 ? 1 : 0, smoothing(18, dt));
  landT = max(0, landT - dt);
}

void drawPlayer() {
  int shirt = color(48, 112, 210), skin = color(245, 202, 165), pants = color(35, 43, 60);
  float lean = sin(PI * laneT) * constrain((LANE_X[lane] - laneFrom) / 150, -1, 1);
  float squash = sin(PI * landT / 0.16);
  float bob = abs(cos(runPhase)) * 6 * (1 - airB) * (1 - slideB);

  pushMatrix();
  translate(playerX, -jumpY - bob - 6 * slideB, -40 * slideB);
  rotateY(-0.3 * lean + sin(runPhase) * 0.08 * (1 - slideB));
  rotateZ(0.32 * lean);
  rotateX(lerp(lerp(0.18, 0.05, airB), -1.3, slideB));
  scale(1 + 0.1 * squash, 1 - 0.16 * squash, 1 + 0.1 * squash);

  for (int side = -1; side <= 1; side += 2) {
    float p = sin(runPhase) * side;
    float runKnee = 0.2 + max(0, -cos(runPhase) * side) * 1.5;
    float hip = lerp(lerp(p * 0.9, side < 0 ? -1.1 : 0.2, airB), side < 0 ? 0 : -0.25, slideB);
    float knee = lerp(lerp(runKnee, side < 0 ? 1.6 : 1.0, airB), side < 0 ? 0.1 : 1.3, slideB);
    float arm = lerp(lerp(-p * 1.0, side < 0 ? 0.6 : -1.7, airB), side * 0.5, slideB);
    float elbow = lerp(-1.35, -0.5, max(airB, slideB));
    limb(side * 11, -42, 0, hip, knee, 21, 8, pants, pants);
    limb(side * 26, -78, 0, arm, elbow, 18, 6, shirt, skin);
  }
  oval3D(0, -64, 0, 23, 29, 16, shirt);
  oval3D(0, -103, 0, 18, 18, 16, skin);
  oval3D(0, -111, 3, 19, 13, 17, color(65, 42, 30));
  popMatrix();
}
