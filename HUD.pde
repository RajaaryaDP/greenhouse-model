void drawHUD() {
  hint(DISABLE_DEPTH_TEST);
  // Restore default 2D-aligned perspective and camera so ortho mode never offsets HUD.
  perspective();
  camera();
  noLights();
  pushStyle();

  drawTopControlPanel();
  drawBottomTelemetryPanel();

  popStyle();
  hint(ENABLE_DEPTH_TEST);
}

void drawTopControlPanel() {
  int px = 18;
  int py = 18;
  int pw = 456;
  int ph = 112;

  stroke(148, 163, 184, 80);
  strokeWeight(1);
  fill(15, 23, 34, 224);
  rect(px, py, pw, ph, 10);
  noStroke();

  fill(248, 250, 252);
  textAlign(LEFT, TOP);
  textSize(16);
  text("SMART GREENHOUSE 3D", px + 14, py + 12);

  String phaseLabel = isNight ? "MALAM" : "SIANG";
  if (paused) {
    phaseLabel += " (JEDA)";
  }
  color phaseColor = isNight ? color(245, 185, 66) : color(74, 185, 92);
  fill(phaseColor);
  textAlign(RIGHT, TOP);
  textSize(13);
  text(phaseLabel + " | " + nf(secondsToNextPhase(), 1, 1) + " dtk", px + pw - 14, py + 14);

  fill(203, 213, 225);
  textAlign(LEFT, TOP);
  textSize(12);
  text("Drag: Putar kamera | Spasi: Jeda | R: Reset", px + 14, py + 42);
  text("A: Auto Siram | W: Siram Manual | L: Mode Lampu | M: Siang/Malam", px + 14, py + 62);
  text("+/-: Kecepatan Kipas | P: Perspektif/Ortografis", px + 14, py + 82);
}

void drawBottomTelemetryPanel() {
  int pw = 316;
  int ph = 188;
  int px = width - pw - 18;
  int py = height - ph - 18;

  stroke(148, 163, 184, 80);
  strokeWeight(1);
  fill(15, 23, 34, 228);
  rect(px, py, pw, ph, 10);
  noStroke();

  fill(248, 250, 252);
  textAlign(LEFT, TOP);
  textSize(14);
  text("DASHBOARD MONITORING", px + 14, py + 12);

  fill(148, 163, 184);
  textAlign(RIGHT, TOP);
  textSize(12);
  text("FPS: " + nf(frameRate, 1, 1), px + pw - 14, py + 14);

  // Soil moisture readout and progress bar.
  int barX = px + 14;
  int barY = py + 58;
  int barW = pw - 28;
  int barH = 10;

  textAlign(LEFT, TOP);
  textSize(12);
  fill(203, 213, 225);
  text("Kelembapan Tanah", px + 14, py + 38);

  color moistColor = isWatering
    ? color(63, 167, 230)
    : (soilMoisture < MOISTURE_TRIGGER ? color(245, 185, 66) : color(74, 185, 92));

  fill(moistColor);
  textAlign(RIGHT, TOP);
  text(round(soilMoisture) + "%", px + pw - 14, py + 38);

  fill(38, 49, 66);
  rect(barX, barY, barW, barH, 4);
  fill(moistColor);
  rect(barX, barY, barW * (soilMoisture / 100.0), barH, 4);

  String waterStatus = isWatering
    ? "MENYIRAM"
    : (soilMoisture < MOISTURE_TRIGGER ? "BUTUH AIR" : "SIAGA");
  String lightModeText = lightMode == LIGHT_AUTO ? "AUTO" : (lightMode == LIGHT_ON ? "ON" : "OFF");

  textAlign(LEFT, TOP);
  textSize(12);
  fill(226, 232, 240);
  text("Auto Siram: " + (autoWaterEnabled ? "ON" : "OFF") + "  |  Status: " + waterStatus, px + 14, py + 80);
  text("Lampu (" + lightModeText + "): " + (growLightOn ? "NYALA" : "MATI")
       + "  |  Cahaya: " + round(lightIntensityPct) + "%", px + 14, py + 104);
  text("Kipas: " + nf(fanOmega, 1, 1) + " rad/s  |  Suhu: " + nf(roomTempC, 1, 1) + " C", px + 14, py + 128);
  text("Proyeksi: " + (useOrtho ? "Ortografis" : "Perspektif"), px + 14, py + 152);
}
