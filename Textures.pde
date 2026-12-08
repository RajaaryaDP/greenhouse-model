PImage texGrass;
PGraphics texSoil;

void initTextures() {
  texGrass = buildGrassTexture();
  texSoil = buildSoilTexture();
}

PImage buildGrassTexture() {
  PImage img = createImage(128, 128, RGB);
  img.loadPixels();
  for (int y = 0; y < img.height; y++) {
    for (int x = 0; x < img.width; x++) {
      boolean tileA = ((x / 16 + y / 16) % 2 == 0);
      boolean blade = ((x * 7 + y * 13) % 19 == 0);
      if (blade) {
        img.pixels[y * img.width + x] = color(92, 162, 74);
      } else if (tileA) {
        img.pixels[y * img.width + x] = color(106, 152, 66);
      } else {
        img.pixels[y * img.width + x] = color(96, 142, 60);
      }
    }
  }
  img.updatePixels();
  return img;
}

PGraphics buildSoilTexture() {
  PGraphics pg = createGraphics(128, 128);
  pg.beginDraw();
  pg.background(108, 76, 52);
  pg.noStroke();

  for (int row = 0; row < 128; row += 16) {
    pg.fill(92, 64, 42);
    pg.rect(0, row, 128, 6);
  }

  for (int i = 0; i < 220; i++) {
    int gx = (i * 37) % 124;
    int gy = (i * 53) % 124;
    pg.fill(i % 2 == 0 ? color(82, 56, 36) : color(126, 92, 64));
    pg.rect(gx, gy, 3, 3);
  }
  pg.endDraw();
  return pg;
}

void drawBaseAndGrass() {
  pushStyle();
  noStroke();

  // Concrete plinth supporting the greenhouse footprint.
  fill(232, 235, 238);
  specular(40, 40, 40);
  shininess(6);
  pushMatrix();
  translate(0, 108, 0);
  box(380, 16, 280);
  popMatrix();

  noTint();
  textureMode(NORMAL);
  beginShape(QUADS);
  texture(texGrass);
  normal(0, -1, 0);
  vertex(-182, 99.6, -132, 0, 0);
  vertex( 182, 99.6, -132, 1, 0);
  vertex( 182, 99.6,  132, 1, 1);
  vertex(-182, 99.6,  132, 0, 1);
  endShape();

  // Subtle floor slab inside the greenhouse border.
  fill(218, 222, 226);
  pushMatrix();
  translate(0, 99.2, 0);
  box(286, 2, 196);
  popMatrix();

  popStyle();
}

void drawSoilSurface() {
  pushStyle();
  noStroke();
  color dryTint = color(255, 244, 224);
  color wetTint = color(155, 138, 124);
  tint(lerpColor(dryTint, wetTint, soilMoisture / 100.0));

  textureMode(NORMAL);
  beginShape(QUADS);
  texture(texSoil);
  normal(0, -1, 0);
  vertex(-108, 75, -58, 0, 0);
  vertex( 108, 75, -58, 1, 0);
  vertex( 108, 75,  58, 1, 1);
  vertex(-108, 75,  58, 0, 1);
  endShape();

  noTint();
  popStyle();
}

void drawFakeShadow() {
  // Visual grounding shadow only, not physical shadow mapping (per P13 limits).
  pushStyle();
  noStroke();
  fill(15, 23, 34, int(lerp(52, 26, nightBlend)));
  pushMatrix();
  translate(6, 118, 8);
  rotateX(HALF_PI);
  ellipse(0, 0, 415, 310);
  popMatrix();
  popStyle();
}
