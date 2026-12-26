import processing.sound.*;
import java.io.File;

final String[] SFX_NAMES = {"coin", "move", "jump", "slide", "power", "shield", "correct", "wrong", "crash"};
final int S_COIN = 0, S_MOVE = 1, S_JUMP = 2, S_SLIDE = 3, S_POWER = 4,
          S_SHIELD = 5, S_CORRECT = 6, S_WRONG = 7, S_CRASH = 8;
AudioSample[] sfx = new AudioSample[SFX_NAMES.length];

int oldState, oldLane, oldLives;
float oldScore, oldJump, oldSlide, oldSafe, oldPower;

void loadSounds() {
  // {nada awal, nada akhir, durasi, campuran noise}
  float[][] synth = {
    {988, 1568, 0.12, 0}, {300, 450, 0.08, 0.2}, {300, 800, 0.2, 0},
    {400, 120, 0.25, 0.7}, {500, 1400, 0.35, 0}, {900, 200, 0.3, 0.4},
    {600, 1200, 0.3, 0}, {250, 150, 0.35, 0}, {160, 40, 0.6, 0.6}
  };
  for (int i = 0; i < sfx.length; i++) {
    String file = SFX_NAMES[i] + ".wav";
    if (new File(dataPath(file)).exists()) sfx[i] = new SoundFile(this, file);  // pakai file kamu
    else sfx[i] = makeSound(synth[i][0], synth[i][1], synth[i][2], synth[i][3]);
  }
}

AudioSample makeSound(float from, float to, float dur, float noisy) {
  float[] data = new float[int(44100 * dur)];
  float phase = 0;
  for (int i = 0; i < data.length; i++) {
    float k = i / float(data.length);
    phase += TWO_PI * lerp(from, to, k) / 44100;
    data[i] = lerp(sin(phase), random(-1, 1), noisy) * (1 - k) * 0.4;
  }
  return new AudioSample(this, data, false, 44100);
}

void playSound(int i) {
  sfx[i].play();
}

// Bandingkan dengan frame sebelumnya, lalu bunyikan suara yang sesuai.
void checkSounds() {
  float power = magnetT + doubleT + shieldT;

  if (oldState == PLAY && state != MENU) {
    if (lane != oldLane) playSound(S_MOVE);
    if (jumpY > 0 && oldJump == 0) playSound(S_JUMP);
    if (slideT > oldSlide) playSound(S_SLIDE);
    if (safeT > oldSafe) playSound(S_SHIELD);
    float gain = score - oldScore;
    if (gain > 0 && gain <= 40) playSound(S_COIN);
    if ((power > oldPower + 1 && safeT <= oldSafe) || lives > oldLives || gain >= 200) playSound(S_POWER);
  }
  if (oldState == TYPING && state == PLAY) playSound(lives < oldLives ? S_WRONG : S_CORRECT);
  if (state == OVER && oldState != OVER) playSound(S_CRASH);

  oldState = state;
  oldLane = lane;
  oldLives = lives;
  oldScore = score;
  oldJump = jumpY;
  oldSlide = slideT;
  oldSafe = safeT;
  oldPower = power;
}
