void setup() {
  size(1040, 680, P3D);
  surface.setTitle("Smart Greenhouse 3D - UAS Grafika Komputer");
  sphereDetail(20);

  initTextures();
  initModels();
  resetState();
  lastMillis = millis();
}

void draw() {
  int now = millis();
  float dt = min((now - lastMillis) / 1000.0, 0.05);
  lastMillis = now;

  updateSimulation(dt);

  color daySky = color(202, 222, 238);
  color nightSky = color(18, 28, 46);
  background(lerpColor(daySky, nightSky, nightBlend));

  applyProjection();

  pushMatrix();
  translate(width * 0.45, height * 0.52, 0);
  scale(1.12);
  rotateX(camPitch);
  rotateY(camYaw);

  applySceneLighting();

  // Solid geometry renders first so depth buffer stays intact for glass pass.
  drawFakeShadow();
  drawBaseAndGrass();
  drawPlanterAndSoil();
  drawPlants();
  drawGreenhouseFrame();
  drawIrrigationPipe();
  drawGrowLightFixture();
  drawExhaustFan();
  drawControlBox();
  drawExteriorBush();

  if (isWatering) {
    drawWaterDrops();
  }

  // Disable depth writes for translucent panels so interior plants remain visible.
  hint(DISABLE_DEPTH_MASK);
  if (growLightOn) {
    drawGrowLightCone();
  }
  drawGlassPanels();
  hint(ENABLE_DEPTH_MASK);

  popMatrix();

  drawHUD();
}

void applyProjection() {
  if (useOrtho) {
    float halfW = width * 0.48;
    float halfH = height * 0.48;
    ortho(-halfW, halfW, -halfH, halfH, -1500, 1500);
  } else {
    perspective();
  }
}

void applySceneLighting() {
  float ambR = lerp(112, 34, nightBlend);
  float ambG = lerp(118, 44, nightBlend);
  float ambB = lerp(126, 68, nightBlend);
  ambientLight(ambR, ambG, ambB);

  lightSpecular(235, 235, 225);

  float dirR = lerp(230, 56, nightBlend);
  float dirG = lerp(224, 76, nightBlend);
  float dirB = lerp(206, 122, nightBlend);
  directionalLight(dirR, dirG, dirB, -0.55, 0.85, -0.45);

  if (growLightOn) {
    lightFalloff(1.0, 0.0022, 0.0);
    pointLight(255, 198, 96, 0, -56, 0);
    lightFalloff(1.0, 0.0, 0.0);
  }
}
