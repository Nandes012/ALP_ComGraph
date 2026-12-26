void label(String s, float x, float y, int size, int c) {
  textAlign(CENTER, CENTER);
  textSize(size);
  fill(c);
  text(s, x, y);
}

boolean over(float x, float y) {
  return abs(mouseX - x) < 110 && abs(mouseY - y) < 25;
}

void button(String s, float x, float y) {
  fill(over(x, y) ? color(120, 210, 60) : color(80, 170, 40));
  rect(x - 110, y - 25, 220, 50, 14);
  label(s, x, y - 2, 22, color(255));
}

void drawHUD() {
  hint(DISABLE_DEPTH_TEST);
  camera();
  noLights();
  noStroke();

  if (state == PLAY || state == TYPING) {
    fill(0, 150);
    rect(10, 10, 210, 105, 10);
    textAlign(LEFT, TOP);
    textSize(20);
    fill(255);
    text("Skor: " + int(score), 22, 18);
    text("Highscore: " + max(highscore, int(score)), 22, 46);
    text("Waktu: " + nf(int(elapsed) / 60, 2) + ":" + nf(int(elapsed) % 60, 2), 22, 74);
    for (int i = 0; i < 3; i++) {
      fill(i < lives ? color(230, 40, 60) : color(90));
      circle(width - 110 + i * 40, 35, 28);
    }
  }
  if (state == PLAY) {
    float[] timers = {magnetT, doubleT, shieldT};
    float y = 145;
    for (int i = 0; i < 3; i++) {
      if (timers[i] > 0) {
        drawIcon(i, 35, y, 44);
        label(ceil(timers[i]) + " dtk", 90, y - 2, 20, color(20));
        y += 52;
      }
    }
    if (gateActive) label("GERBANG KETIK", width / 2, 150, 30, color(255));
    else if (msgTime > 0) label(msg, width / 2, 150, 30, color(20));
  }
  if (state == TYPING) drawTyping();

  if (state == MENU) {
    fill(0, 170);
    rect(0, 0, width, height);
    label("DIKEJAR LAURY", width / 2, 130, 64, color(255, 200, 40));
    label("A/D atau geser: pindah jalur", width / 2, 215, 20, color(255));
    label("W/Spasi: lompati batu dan kayu   S: meluncur di bawah palang", width / 2, 245, 20, color(255));
    label("Tembok dan gerobak harus dihindari", width / 2, 275, 20, color(255));
    label("Ketik kalimat di gerbang sebelum waktu habis", width / 2, 305, 20, color(255));
    for (int i = 0; i < 4; i++) drawIcon(i, width / 2 - 90 + i * 60, 350, 44);
    label("Highscore: " + highscore, width / 2, 397, 24, color(255, 230, 120));
    button("MULAI", width / 2, 450);
  }

  if (state == OVER) {
    fill(0, 190);
    rect(0, 0, width, height);
    label("GAME OVER", width / 2, 120, 60, color(255, 80, 60));
    label(overReason, width / 2, 180, 22, color(255));
    label("Skor: " + int(score), width / 2, 240, 34, color(255));
    label("Highscore: " + highscore, width / 2, 285, 28, color(255, 230, 120));
    label("Bertahan: " + int(elapsed) + " detik", width / 2, 325, 22, color(255));
    if (newRecord) label("REKOR BARU!", width / 2, 362, 24, color(120, 255, 120));
    button("RESTART (R)", width / 2, 430);
    button("MAIN MENU (M)", width / 2, 495);
  }
}
