final String[] MENU_ITEMS = {"MULAI", "CARA BERMAIN", "KELUAR"};
final float MENU_X = 190;
int menuIndex = 0;
boolean showHelp = false;

float menuY(int i) { return 300 + i * 65; }

// Kembali ke menu dengan jalan yang bersih.
void openMenu() {
  resetGame();
  state = MENU;
  menuIndex = 0;
  showHelp = false;
}

void chooseMenu(int i) {
  if (i == 0) resetGame();
  else if (i == 1) showHelp = true;
  else exit();
}

void drawMenu() {
  // Latar belakang hidup: jalan bergulir dan karakter berlari.
  distance += 5;
  runPhase += 0.2;

  if (showHelp) {
    drawHelp();
    return;
  }

  fill(0, 80);
  rect(0, 0, width, height);
  label("DIKEJAR LAURY", width / 2 + 4, 94, 72, color(90, 40, 10));
  label("DIKEJAR LAURY", width / 2, 90, 72, color(255, 200, 40));
  label("~ Typing Run ~", width / 2, 155, 26, color(255));

  for (int i = 0; i < MENU_ITEMS.length; i++) {
    if (over(MENU_X, menuY(i))) menuIndex = i;
    boolean selected = i == menuIndex;
    float grow = selected ? 8 : 0;
    fill(selected ? color(255, 170, 30) : color(80, 170, 40));
    rect(MENU_X - 110 - grow, menuY(i) - 25, 220 + grow * 2, 50, 14);
    label(MENU_ITEMS[i], MENU_X, menuY(i) - 2, 22, color(255));
  }

  fill(0, 150);
  rect(width - 260, height - 75, 240, 55, 12);
  label("Highscore: " + highscore, width - 140, height - 50, 24, color(255, 230, 120));
}

void drawHelp() {
  fill(0, 200);
  rect(0, 0, width, height);
  label("CARA BERMAIN", width / 2, 60, 40, color(255, 200, 40));
  label("A/D atau geser kiri/kanan: pindah jalur", width / 2, 120, 20, color(255));
  label("W/Spasi atau geser atas: lompati batu dan kayu", width / 2, 150, 20, color(255));
  label("S atau geser bawah: meluncur di bawah palang dan gapura", width / 2, 180, 20, color(255));
  label("Tembok dan gerobak harus dihindari", width / 2, 210, 20, color(255));
  label("Ketik kalimat di gerbang sebelum waktu habis", width / 2, 240, 20, color(255));

  String[] info = {"Magnet: tarik koin (10 dtk)", "Skor 2X (15 dtk)",
                   "Perisai: tahan 1 rintangan (20 dtk)", "Nyawa +1, atau skor +200 jika penuh"};
  textAlign(LEFT, CENTER);
  for (int i = 0; i < 4; i++) {
    drawIcon(i, 270, 295 + i * 48, 40);
    textAlign(LEFT, CENTER);
    textSize(20);
    fill(255);
    text(info[i], 305, 293 + i * 48);
  }
  button("KEMBALI", width / 2, 530);
}
