final String[] KEY_ROWS = {"qwertyuiop", "asdfghjkl", "zxcvbnm<", " "};

void startTyping() {
  state = TYPING;
  target = sentences[int(random(sentences.length))];
  typed = "";
  typeLimit = constrain(3 + target.length() * 0.2, 5, 10) * (PHONE ? 2 : 1);
  typeTime = typeLimit;
}

void updateTyping(float dt) {
  elapsed += dt;
  typeTime -= dt;
  if (typeTime > 0) return;
  lives--;
  if (lives <= 0) endGame("Nyawa habis, Laury menangkapmu!");
  else finishGate("Waktu habis! Nyawa -1");
}

void finishGate(String text) {
  showMsg(text);
  gateActive = false;
  gateTimer = random(15, 30);
  rowDist = 700;
  state = PLAY;
}

void typeKey(char k) {
  if (k == BACKSPACE) {
    if (typed.length() > 0) typed = typed.substring(0, typed.length() - 1);
  } else if (k >= ' ' && k <= '~' && typed.length() < target.length()) {
    typed += k;
    if (typed.equalsIgnoreCase(target)) {
      int bonus = BASE_BONUS * (5 + round(15 * typeTime / typeLimit)) * multiplier();
      score += bonus;
      finishGate("Benar! +" + bonus + " poin");
    }
  }
}

float keyW(int r) { return r == 3 ? 360 : 70; }
float keyX(int r, int i) { return width / 2 + (i - (KEY_ROWS[r].length() - 1) / 2.0) * 76; }
float keyY(int r) { return 365 + r * 58; }

void clickKeyboard() {
  for (int r = 0; r < KEY_ROWS.length; r++) {
    for (int i = 0; i < KEY_ROWS[r].length(); i++) {
      if (abs(mouseX - keyX(r, i)) < keyW(r) / 2 && abs(mouseY - keyY(r)) < 25) {
        char k = KEY_ROWS[r].charAt(i);
        typeKey(k == '<' ? BACKSPACE : k);
        return;
      }
    }
  }
}

void drawTyping() {
  fill(255, 248, 225);
  rect(100, 125, 700, 205, 20);
  label("KETIK CEPAT!", width / 2, 150, 28, color(200, 90, 20));
  label(target, width / 2, 195, 23, color(40));
  boolean correct = target.toLowerCase().startsWith(typed.toLowerCase());
  fill(255);
  rect(130, 220, 640, 46, 10);
  label(typed + "_", width / 2, 241, 23, correct ? color(30, 140, 50) : color(220, 30, 30));
  fill(typeTime > 2 ? color(80, 180, 60) : color(230, 50, 40));
  rect(130, 280, 640 * max(0, typeTime / typeLimit), 12, 6);
  label(nf(max(0, typeTime), 1, 1) + " dtk", width / 2, 312, 18, color(60));

  for (int r = 0; r < KEY_ROWS.length; r++) {
    for (int i = 0; i < KEY_ROWS[r].length(); i++) {
      char k = KEY_ROWS[r].charAt(i);
      fill(60, 220);
      rect(keyX(r, i) - keyW(r) / 2, keyY(r) - 25, keyW(r), 50, 8);
      label(k == '<' ? "HAPUS" : k == ' ' ? "spasi" : str(k), keyX(r, i), keyY(r) - 2, k == '<' ? 16 : 22, color(255));
    }
  }
}
