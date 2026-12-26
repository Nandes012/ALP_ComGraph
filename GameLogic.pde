void resetGame() {
  obstacles.clear();
  coins.clear();
  powerups.clear();
  trail.clear();
  trail.add(new float[] {0, 0, 0, 0});
  lane = 1;
  lives = 3;
  playerX = jumpY = jumpV = slideT = score = elapsed = distance = msgTime = 0;
  pigX = pigY = camX = camY = 0;
  pigZ = 105 + lives * 32;
  speed = 600;
  rowDist = 400;
  gateTimer = random(15, 30);
  gateActive = newRecord = false;
  typed = buffered = "";
  laneFrom = 0;
  laneT = 1;
  airB = slideB = landT = pigAirB = pigSlideB = pigLean = 0;
  magnetT = doubleT = shieldT = safeT = 0;
  powerTimer = random(6, 10);
  state = PLAY;
}

float smoothing(float rate, float dt) {
  return 1 - exp(-rate * dt);
}

void showMsg(String text) {
  msg = text;
  msgTime = 2;
}

void updateRun(float dt) {
  elapsed += dt;
  speed = min(600 + elapsed * 4, 1100);
  float move = speed * dt;
  distance += move;
  runPhase += (10 + speed * 0.004) * dt;

  magnetT = max(0, magnetT - dt);
  doubleT = max(0, doubleT - dt);
  shieldT = max(0, shieldT - dt);
  safeT = max(0, safeT - dt);
  powerTimer -= dt;

  movePlayer(dt);

  if (!gateActive) {
    gateTimer -= dt;
    rowDist -= move;
    if (gateTimer <= 0) {
      gateActive = true;
      gateZ = -2800;
    } else if (rowDist <= 0) {
      spawnRow();
      rowDist = random(600, 850);
    }
  }

  updateObstacles(move);
  if (state == OVER) return;
  updateCoins(move, dt);
  updatePowerUps(move);

  if (gateActive) {
    gateZ += move;
    if (gateZ >= -150) startTyping();
  }
}

void updateFollowers(float dt) {
  updatePig(dt);
  updatePlayerPose(dt);
  updateCamera(dt);
}

void endGame(String reason) {
  state = OVER;
  overReason = reason;
  overAt = millis();
  if (int(score) > highscore) {
    highscore = int(score);
    newRecord = true;
    saveStrings(sketchPath("highscore.txt"), new String[] { str(highscore) });
  }
}
