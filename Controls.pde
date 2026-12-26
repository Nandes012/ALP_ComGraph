void keyPressed() {
  if (state == MENU) {
    if (key == ENTER || key == RETURN) resetGame();
  } else if (state == PLAY) {
    if (keyCode == LEFT || key == 'a' || key == 'A') act("left");
    if (keyCode == RIGHT || key == 'd' || key == 'D') act("right");
    if (keyCode == UP || key == 'w' || key == 'W' || key == ' ') act("up");
    if (keyCode == DOWN || key == 's' || key == 'S') act("down");
  } else if (state == TYPING) {
    if (key != CODED) typeKey(key);
  } else if (millis() - overAt > 800) {
    if (key == 'r' || key == 'R') resetGame();
    if (key == 'm' || key == 'M') state = MENU;
  }
}

void mousePressed() {
  pressX = mouseX;
  pressY = mouseY;
  swiping = state == PLAY;
  if (state == MENU && over(width / 2, 450)) resetGame();
  else if (state == OVER && millis() - overAt > 800) {
    if (over(width / 2, 430)) resetGame();
    else if (over(width / 2, 495)) state = MENU;
  } else if (state == TYPING) {
    clickKeyboard();
  }
}

void mouseDragged() {
  float dx = mouseX - pressX, dy = mouseY - pressY;
  if (!swiping || max(abs(dx), abs(dy)) < 30) return;
  if (abs(dx) > abs(dy)) act(dx > 0 ? "right" : "left");
  else act(dy > 0 ? "down" : "up");
  swiping = false;
}
