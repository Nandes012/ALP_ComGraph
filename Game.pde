// DIKEJAR LAURY - Typing Run (Processing Java Mode)

final int MENU = 0, PLAY = 1, TYPING = 2, OVER = 3;
final float[] LANE_X = {-150, 0, 150};
final int BASE_BONUS = 10;
final float PIG_DELAY = 0.2;             // babi meniru pemain setelah jeda ini (detik)
final float PIG_SIZE = 0.65;             // ukuran babi
final boolean PHONE = false;             // true = waktu mengetik 2x lebih lama

ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
ArrayList<Coin> coins = new ArrayList<Coin>();
ArrayList<PowerUp> powerups = new ArrayList<PowerUp>();
ArrayList<float[]> trail = new ArrayList<float[]>();  // {waktu, x, lompatan, meluncur}

int state = MENU, lane = 1, lives, highscore = 0;
float playerX, score, elapsed, speed, rowDist, gateTimer, gateZ, distance;
float typeTime, typeLimit, msgTime, overAt, jumpY, jumpV, slideT, runPhase;
float pigX, pigY, pigZ, camX, camY, pressX, pressY;
float laneFrom, laneT, airB, slideB, landT, pigAirB, pigSlideB, pigLean;
float magnetT, doubleT, shieldT, safeT, powerTimer;
boolean gateActive, newRecord, swiping;
String target = "", typed = "", msg = "", overReason = "", buffered = "";
long lastNano;

PImage grassTex, roadTex, rockTex, brickTex, woodTex;
PShape rockShape;

void setup() {
  size(900, 600, P3D);
  smooth(4);
  frameRate(60);
  sphereDetail(12);
  textureMode(NORMAL);
  textureWrap(REPEAT);
  grassTex = makeTex(color(79, 154, 65), -1);
  roadTex = makeTex(color(110, 86, 68), 0);
  rockTex = makeTex(color(130, 122, 112), 1);
  brickTex = makeTex(color(164, 72, 47), 2);
  woodTex = makeTex(color(138, 90, 50), 3);
  noStroke();
  rockShape = createShape(SPHERE, 1);
  rockShape.setStroke(false);
  rockShape.setTexture(rockTex);
  loadSounds();

  String[] data = loadStrings(sketchPath("highscore.txt"));
  if (data != null && data.length > 0) highscore = int(data[0]);
  resetGame();
  state = MENU;
  lastNano = System.nanoTime();
}

void draw() {
  long now = System.nanoTime();
  float dt = min((now - lastNano) / 1000000000.0, 0.05);
  lastNano = now;

  if (state == PLAY) updateRun(dt);
  else if (state == TYPING) updateTyping(dt);
  if (state == PLAY || state == TYPING) updateFollowers(dt);
  checkSounds();

  msgTime -= dt;
  drawWorld();
  drawHUD();
}
