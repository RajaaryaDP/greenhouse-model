void mouseDragged() {
  camYaw += (mouseX - pmouseX) * 0.01;
  camPitch = constrain(camPitch - (mouseY - pmouseY) * 0.008, -0.85, -0.08);
}

void keyPressed() {
  if (key == ' ') {
    paused = !paused;
  } else if (key == 'a' || key == 'A') {
    autoWaterEnabled = !autoWaterEnabled;
    if (!autoWaterEnabled) {
      isWatering = false;
      dropPhase = 0.0;
    }
  } else if (key == 'w' || key == 'W') {
    if (soilMoisture < MOISTURE_TARGET) {
      isWatering = true;
    }
  } else if (key == 'l' || key == 'L') {
    lightMode = (lightMode + 1) % 3;
  } else if (key == 'm' || key == 'M') {
    cycleTimer = isNight ? 2.0 : (CYCLE_DURATION * 0.5 + 2.0);
  } else if (key == '+' || key == '=') {
    fanOmega = min(FAN_MAX_OMEGA, fanOmega + 1.0);
  } else if (key == '-' || key == '_') {
    fanOmega = max(FAN_MIN_OMEGA, fanOmega - 1.0);
  } else if (key == 'p' || key == 'P') {
    useOrtho = !useOrtho;
  } else if (key == 'r' || key == 'R') {
    resetState();
  }
}
