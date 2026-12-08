final int LIGHT_AUTO = 0;
final int LIGHT_ON = 1;
final int LIGHT_OFF = 2;

final float CYCLE_DURATION = 20.0;
final float MOISTURE_TRIGGER = 38.0;
final float MOISTURE_TARGET = 86.0;
final float FAN_MIN_OMEGA = 0.0;
final float FAN_MAX_OMEGA = 8.0;

float camYaw;
float camPitch;
boolean useOrtho;
boolean paused;

int lastMillis;
float simTime;
float cycleTimer;
float nightBlend;
boolean isNight;

boolean autoWaterEnabled;
boolean isWatering;
float soilMoisture;
float dropPhase;
float plantHealthVisual;

int lightMode;
boolean growLightOn;
float lightIntensityPct;
float roomTempC;

float fanOmega;
float fanAngle;

void resetState() {
  camYaw = 0.58;
  camPitch = -0.34;
  useOrtho = false;
  paused = false;

  simTime = 0.0;
  cycleTimer = 2.0;
  nightBlend = 0.0;
  isNight = false;

  autoWaterEnabled = true;
  isWatering = false;
  soilMoisture = 74.0;
  dropPhase = 0.0;
  plantHealthVisual = 0.85;

  lightMode = LIGHT_AUTO;
  growLightOn = false;
  lightIntensityPct = 85.0;
  roomTempC = 26.8;

  fanOmega = 4.0;
  fanAngle = 0.0;
}

void updateSimulation(float dt) {
  if (!paused) {
    simTime += dt;
    cycleTimer = (cycleTimer + dt) % CYCLE_DURATION;
    fanAngle = (fanAngle + fanOmega * dt) % TWO_PI;

    updateWateringLogic(dt);
  }

  updateDayNightAndLight();

  float targetHealth = constrain(map(soilMoisture, 15.0, 80.0, 0.0, 1.0), 0.0, 1.0);
  if (!paused) {
    plantHealthVisual = lerp(plantHealthVisual, targetHealth, min(1.0, dt * 2.8));
  }

  float baseTemp = lerp(28.5, 22.0, nightBlend);
  float fanCooling = map(fanOmega, FAN_MIN_OMEGA, FAN_MAX_OMEGA, 0.0, 3.2);
  float waterCooling = isWatering ? 0.8 : 0.0;
  roomTempC = baseTemp - fanCooling - waterCooling;
}

void updateWateringLogic(float dt) {
  if (autoWaterEnabled && !isWatering && soilMoisture <= MOISTURE_TRIGGER) {
    isWatering = true;
  }

  if (isWatering) {
    soilMoisture = min(100.0, soilMoisture + 16.0 * dt);
    dropPhase = (dropPhase + dt * 1.45) % 1.0;
    if (soilMoisture >= MOISTURE_TARGET) {
      isWatering = false;
      dropPhase = 0.0;
    }
  } else {
    float dryRate = lerp(4.2, 2.4, nightBlend);
    soilMoisture = max(0.0, soilMoisture - dryRate * dt);
  }
}

void updateDayNightAndLight() {
  float halfCycle = CYCLE_DURATION * 0.5;
  isNight = (cycleTimer >= halfCycle);

  // Ease sky and directional lighting smoothly across 2-second dusk/dawn windows.
  float transition = 2.0;
  float rawNight;
  if (cycleTimer < halfCycle - transition) {
    rawNight = 0.0;
  } else if (cycleTimer < halfCycle) {
    rawNight = (cycleTimer - (halfCycle - transition)) / transition;
  } else if (cycleTimer < CYCLE_DURATION - transition) {
    rawNight = 1.0;
  } else {
    rawNight = 1.0 - (cycleTimer - (CYCLE_DURATION - transition)) / transition;
  }
  nightBlend = easeInOutQuad(constrain(rawNight, 0.0, 1.0));

  if (lightMode == LIGHT_AUTO) {
    growLightOn = isNight;
  } else if (lightMode == LIGHT_ON) {
    growLightOn = true;
  } else {
    growLightOn = false;
  }

  float naturalLight = lerp(88.0, 12.0, nightBlend);
  float lampBoost = growLightOn ? 58.0 : 0.0;
  lightIntensityPct = constrain(naturalLight + lampBoost, 0.0, 100.0);
}

float easeInOutQuad(float t) {
  if (t < 0.5) {
    return 2.0 * t * t;
  }
  float inv = 1.0 - t;
  return 1.0 - 2.0 * inv * inv;
}

float secondsToNextPhase() {
  float halfCycle = CYCLE_DURATION * 0.5;
  if (isNight) {
    return max(0.0, CYCLE_DURATION - cycleTimer);
  }
  return max(0.0, halfCycle - cycleTimer);
}
