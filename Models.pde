PShape greenhouseFrame;
PShape planterWalls;
PShape irrigationPipe;
PShape controlBoxShape;
PShape exteriorBush;
PShape plantModel;

final float[] PLANT_COLS = {-78, -26, 26, 78};
final float[] PLANT_ROWS = {-26, 26};
final float ROOF_SLOPE_ANGLE = atan2(65.0, 100.0);
final float ROOF_RAFTER_LEN = sqrt(100.0 * 100.0 + 65.0 * 65.0);

void initModels() {
  greenhouseFrame = buildGreenhouseFrame();
  planterWalls = buildPlanterWalls();
  irrigationPipe = buildIrrigationPipe();
  controlBoxShape = buildControlBox();
  exteriorBush = buildExteriorBush();

  plantModel = loadShape("tanaman.obj");
  if (plantModel != null) {
    // Allow dynamic fill and material shading per frame based on soil moisture.
    plantModel.disableStyle();
  }
}

PShape makeBoxChild(float w, float h, float d, float tx, float ty, float tz, color c) {
  PShape part = createShape(BOX, w, h, d);
  part.setFill(c);
  part.setStroke(false);
  part.translate(tx, ty, tz);
  return part;
}

PShape buildGreenhouseFrame() {
  PShape group = createShape(GROUP);
  color alu = color(168, 180, 192);
  float t = 6;
  float[] bayX = {-145, 0, 145};

  // Bottom sill and top eaves perimeter beams.
  group.addChild(makeBoxChild(296, t, t, 0, 96, 100, alu));
  group.addChild(makeBoxChild(296, t, t, 0, 96, -100, alu));
  group.addChild(makeBoxChild(t, t, 206, -145, 96, 0, alu));
  group.addChild(makeBoxChild(t, t, 206, 145, 96, 0, alu));

  group.addChild(makeBoxChild(296, t, t, 0, -25, 100, alu));
  group.addChild(makeBoxChild(296, t, t, 0, -25, -100, alu));
  group.addChild(makeBoxChild(t, t, 206, -145, -25, 0, alu));
  group.addChild(makeBoxChild(t, t, 206, 145, -25, 0, alu));

  // Ridge beam and mid-height longitudinal mullion bars.
  group.addChild(makeBoxChild(296, t, t, 0, -90, 0, alu));
  group.addChild(makeBoxChild(290, 3, 3, 0, 36, 100, alu));
  group.addChild(makeBoxChild(290, 3, 3, 0, 36, -100, alu));

  // Vertical posts and gable rafters at left, center, and right frames.
  for (int i = 0; i < bayX.length; i++) {
    float bx = bayX[i];
    group.addChild(makeBoxChild(t, 124, t, bx, 35, 100, alu));
    group.addChild(makeBoxChild(t, 124, t, bx, 35, -100, alu));

    PShape rafterFront = createShape(BOX, t, t, ROOF_RAFTER_LEN);
    rafterFront.setFill(alu);
    rafterFront.setStroke(false);
    rafterFront.rotateX(-ROOF_SLOPE_ANGLE);
    rafterFront.translate(bx, -57.5, 50);
    group.addChild(rafterFront);

    PShape rafterBack = createShape(BOX, t, t, ROOF_RAFTER_LEN);
    rafterBack.setFill(alu);
    rafterBack.setStroke(false);
    rafterBack.rotateX(ROOF_SLOPE_ANGLE);
    rafterBack.translate(bx, -57.5, -50);
    group.addChild(rafterBack);
  }

  // Gable center mullions on left and right end walls.
  group.addChild(makeBoxChild(4, 186, 4, -145, 3, 0, alu));
  group.addChild(makeBoxChild(4, 65, 4, 145, -57, 0, alu));
  group.addChild(makeBoxChild(4, 58, 4, 145, 67, 0, alu));

  return group;
}

PShape buildPlanterWalls() {
  PShape group = createShape(GROUP);
  color wallColor = color(236, 238, 240);
  group.addChild(makeBoxChild(236, 30, 10, 0, 84, 63, wallColor));
  group.addChild(makeBoxChild(236, 30, 10, 0, 84, -63, wallColor));
  group.addChild(makeBoxChild(10, 30, 116, -113, 84, 0, wallColor));
  group.addChild(makeBoxChild(10, 30, 116, 113, 84, 0, wallColor));
  return group;
}

PShape buildIrrigationPipe() {
  PShape group = createShape(GROUP);
  color pipeColor = color(48, 56, 66);
  color nozzleColor = color(35, 125, 185);

  group.addChild(makeBoxChild(184, 5, 5, 10, 30, 44, pipeColor));
  group.addChild(makeBoxChild(5, 69, 5, 100, 64, 44, pipeColor));

  for (int i = 0; i < PLANT_COLS.length; i++) {
    float nx = PLANT_COLS[i];
    group.addChild(makeBoxChild(6, 9, 6, nx, 35, 44, nozzleColor));
  }
  return group;
}

PShape buildControlBox() {
  PShape group = createShape(GROUP);
  color boxWhite = color(234, 238, 242);
  color conduit = color(58, 66, 76);

  group.addChild(makeBoxChild(14, 42, 30, -153, 46, 20, boxWhite));
  group.addChild(makeBoxChild(3, 34, 3, -153, 83, 14, conduit));
  group.addChild(makeBoxChild(3, 34, 3, -153, 83, 26, conduit));
  return group;
}

PShape buildExteriorBush() {
  PShape group = createShape(GROUP);
  color bushGreen = color(90, 148, 58);

  PShape s1 = createShape(SPHERE, 14);
  s1.setFill(bushGreen);
  s1.setStroke(false);
  s1.translate(-156, 89, 102);
  group.addChild(s1);

  PShape s2 = createShape(SPHERE, 11);
  s2.setFill(color(104, 162, 68));
  s2.setStroke(false);
  s2.translate(-145, 92, 107);
  group.addChild(s2);

  PShape s3 = createShape(SPHERE, 10);
  s3.setFill(color(78, 134, 50));
  s3.setStroke(false);
  s3.translate(-165, 93, 97);
  group.addChild(s3);
  return group;
}

void drawGreenhouseFrame() {
  pushStyle();
  specular(235, 238, 245);
  shininess(42);
  shape(greenhouseFrame);
  popStyle();
}

void drawPlanterAndSoil() {
  pushStyle();
  specular(30, 30, 30);
  shininess(4);
  shape(planterWalls);
  popStyle();
  drawSoilSurface();
}

void drawPlants() {
  pushStyle();
  noStroke();

  color dryLeaf = color(162, 164, 72);
  color lushLeaf = color(70, 168, 78);
  fill(lerpColor(dryLeaf, lushLeaf, plantHealthVisual));
  specular(60, 85, 60);
  shininess(8);

  float easedHealth = easeInOutQuad(plantHealthVisual);
  float scaleXZ = lerp(0.95, 1.48, easedHealth);
  float scaleY = lerp(0.82, 1.42, easedHealth);
  float breezeAmp = map(fanOmega, FAN_MIN_OMEGA, FAN_MAX_OMEGA, 0.0, 0.09);

  int idx = 0;
  for (int r = 0; r < PLANT_ROWS.length; r++) {
    for (int c = 0; c < PLANT_COLS.length; c++) {
      float px = PLANT_COLS[c];
      float pz = PLANT_ROWS[r];
      float sway = sin(simTime * (1.8 + fanOmega * 0.45) + idx * 0.9) * breezeAmp;

      pushMatrix();
      translate(px, 75, pz);
      rotateY(idx * 0.55);
      rotateZ(sway);
      scale(scaleXZ, scaleY, scaleXZ);
      if (plantModel != null) {
        shape(plantModel);
      } else {
        drawFallbackPlant();
      }
      popMatrix();
      idx++;
    }
  }
  popStyle();
}

void drawFallbackPlant() {
  for (int i = 0; i < 6; i++) {
    pushMatrix();
    rotateY(i * TWO_PI / 6.0);
    translate(7, -10, 0);
    rotateZ(-0.55);
    box(12, 3, 7);
    popMatrix();
  }
}

void drawIrrigationPipe() {
  pushStyle();
  specular(130, 140, 150);
  shininess(22);
  shape(irrigationPipe);
  popStyle();
}

void drawWaterDrops() {
  pushStyle();
  noStroke();
  fill(63, 167, 230);
  specular(255, 255, 255);
  shininess(64);

  for (int i = 0; i < PLANT_COLS.length; i++) {
    float nx = PLANT_COLS[i];
    for (int d = 0; d < 2; d++) {
      float t = (dropPhase + i * 0.14 + d * 0.5) % 1.0;
      float fallY = lerp(40.0, 74.0, t * t);
      float dropScale = lerp(0.75, 1.05, t);

      pushMatrix();
      translate(nx, fallY, 44);
      scale(dropScale, dropScale * 1.35, dropScale);
      sphere(3.6);
      popMatrix();

      if (t > 0.84) {
        float ringT = (t - 0.84) / 0.16;
        pushMatrix();
        translate(nx, 74.5, 44);
        rotateX(HALF_PI);
        noFill();
        stroke(120, 200, 245, int(190 * (1.0 - ringT)));
        strokeWeight(1.5);
        ellipse(0, 0, 8 + ringT * 18, 8 + ringT * 18);
        popMatrix();
        noStroke();
        fill(63, 167, 230);
      }
    }
  }
  popStyle();
}

void drawGrowLightFixture() {
  pushStyle();
  noStroke();

  fill(175, 184, 194);
  specular(210, 210, 210);
  shininess(30);
  pushMatrix();
  translate(0, -80, 0);
  box(4, 20, 4);
  popMatrix();

  fill(238, 242, 246);
  pushMatrix();
  translate(0, -66, 0);
  box(34, 12, 34);
  popMatrix();

  if (growLightOn) {
    fill(255, 224, 128);
    emissive(255, 204, 92);
  } else {
    fill(140, 148, 158);
    emissive(0);
  }
  pushMatrix();
  translate(0, -58, 0);
  box(26, 4, 26);
  popMatrix();

  emissive(0);
  popStyle();
}

void drawExhaustFan() {
  pushStyle();
  noStroke();

  pushMatrix();
  translate(141, 6, 0);

  fill(232, 236, 240);
  specular(120, 120, 120);
  shininess(18);
  box(10, 56, 56);

  fill(46, 54, 64);
  pushMatrix();
  translate(-3, 0, 0);
  box(6, 44, 44);
  popMatrix();

  // Rear vent louver grille so orbiting behind the greenhouse stays detailed.
  fill(78, 88, 100);
  for (int sl = -14; sl <= 14; sl += 7) {
    pushMatrix();
    translate(5.5, sl, 0);
    box(2, 3, 40);
    popMatrix();
  }

  // Hierarchical blade rotation around local X axis.
  pushMatrix();
  translate(-7, 0, 0);
  rotateX(fanAngle);

  fill(178, 188, 198);
  specular(220, 220, 220);
  shininess(36);
  for (int i = 0; i < 5; i++) {
    pushMatrix();
    rotateX(i * TWO_PI / 5.0);
    translate(0, -11, 0);
    rotateY(0.28);
    box(3, 18, 7);
    popMatrix();
  }
  fill(96, 108, 120);
  sphere(5.5);
  popMatrix();

  popMatrix();
  popStyle();
}

void drawControlBox() {
  pushStyle();
  specular(80, 80, 80);
  shininess(12);
  shape(controlBoxShape);

  color ledColor;
  if (isWatering) {
    ledColor = color(63, 167, 230);
  } else if (soilMoisture < MOISTURE_TRIGGER) {
    ledColor = color(245, 185, 66);
  } else {
    ledColor = color(74, 185, 92);
  }

  noStroke();
  fill(ledColor);
  emissive(red(ledColor) * 0.6, green(ledColor) * 0.6, blue(ledColor) * 0.6);
  pushMatrix();
  translate(-160.5, 42, 20);
  box(2, 8, 8);
  popMatrix();
  emissive(0);
  popStyle();
}

void drawExteriorBush() {
  pushStyle();
  specular(30, 50, 30);
  shininess(4);
  shape(exteriorBush);
  popStyle();
}

void drawGrowLightCone() {
  pushStyle();
  noStroke();
  fill(255, 218, 122, int(lerp(24, 52, nightBlend)));

  float topHalf = 13;
  float botHalfX = 104;
  float botHalfZ = 58;
  float yTop = -56;
  float yBot = 74;

  beginShape(QUADS);
  vertex(-topHalf, yTop,  topHalf);
  vertex( topHalf, yTop,  topHalf);
  vertex( botHalfX, yBot,  botHalfZ);
  vertex(-botHalfX, yBot,  botHalfZ);

  vertex( topHalf, yTop, -topHalf);
  vertex(-topHalf, yTop, -topHalf);
  vertex(-botHalfX, yBot, -botHalfZ);
  vertex( botHalfX, yBot, -botHalfZ);

  vertex(-topHalf, yTop, -topHalf);
  vertex(-topHalf, yTop,  topHalf);
  vertex(-botHalfX, yBot,  botHalfZ);
  vertex(-botHalfX, yBot, -botHalfZ);

  vertex( topHalf, yTop,  topHalf);
  vertex( topHalf, yTop, -topHalf);
  vertex( botHalfX, yBot, -botHalfZ);
  vertex( botHalfX, yBot,  botHalfZ);
  endShape();
  popStyle();
}

void drawGlassPanels() {
  pushStyle();
  noStroke();
  fill(198, 230, 248, int(lerp(42, 28, nightBlend)));

  beginShape(QUADS);
  // Front and back long walls.
  normal(0, 0, 1);
  vertex(-142, -25, 100);
  vertex( 142, -25, 100);
  vertex( 142,  95, 100);
  vertex(-142,  95, 100);

  normal(0, 0, -1);
  vertex( 142, -25, -100);
  vertex(-142, -25, -100);
  vertex(-142,  95, -100);
  vertex( 142,  95, -100);

  // Left and right rectangular lower end walls.
  normal(-1, 0, 0);
  vertex(-145, -25, -98);
  vertex(-145, -25,  98);
  vertex(-145,  95,  98);
  vertex(-145,  95, -98);

  normal(1, 0, 0);
  vertex(145, -25,  98);
  vertex(145, -25, -98);
  vertex(145,  95, -98);
  vertex(145,  95,  98);

  // Sloped gable roof glass panels.
  normal(0, -0.84, 0.54);
  vertex(-142, -90, 0);
  vertex( 142, -90, 0);
  vertex( 142, -25, 100);
  vertex(-142, -25, 100);

  normal(0, -0.84, -0.54);
  vertex( 142, -90, 0);
  vertex(-142, -90, 0);
  vertex(-142, -25, -100);
  vertex( 142, -25, -100);
  endShape();

  // Left and right gable roof triangles.
  beginShape(TRIANGLES);
  normal(-1, 0, 0);
  vertex(-145, -90, 0);
  vertex(-145, -25, -98);
  vertex(-145, -25,  98);

  normal(1, 0, 0);
  vertex(145, -90, 0);
  vertex(145, -25,  98);
  vertex(145, -25, -98);
  endShape();

  popStyle();
}
