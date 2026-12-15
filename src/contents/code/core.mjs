export let KWin = null;
export let Workspace = null;
export let QML = {};
export let config = {};

export function init(kwin, workspace) {
  console.log("FancyKZones: Loading APIs...");
  KWin = kwin || null;
  Workspace = workspace || null;
}

const configKeys = [
  // [name, default]
  ["enableZoneSelector", true],
  ["zoneSelectorTriggerDistance", 1],
  ["enableZoneOverlay", true],
  ["zoneOverlayShowWhen", 0],
  ["zoneOverlayHighlightTarget", 0],
  ["zoneOverlayIndicatorDisplay", 0],
  ["enableEdgeMode", 0],
  ["edgeSnappingTriggerDistance", 1],
  ["bumpStartsSpanning", false],
  ["rememberWindowGeometries", true],
  ["disableZonedWindowBorders", false],
  ["showOsdMessages", true],
  ["fadeWindowsWhileMoving", false],
  ["zoneSpanningDistance", 40],
  ["enableDwellSpanning", true],
  ["dwellSpanningDelay", 600],
  ["autoSnapAllNew", false],
  ["filterMode", 0],
  ["filterList", ""],
  ["pollingRate", 100],
  ["enableDebugLogging", false],
  ["enableDebugOverlay", false],
];

export function registerQMLComponent(name, component) {
  try {
    QML[name] = component;
  } catch (error) {
    console.error("FancyKZones: Error registering QML component:", error);
  }
}

export function readConfig() {
  const values = {};
  for (const [name, fallback] of configKeys) {
    values[name] = KWin.readConfig(name, fallback);
  }
  // highlight anywhere in the zone when adjacent zone spanning is enabled
  if (values.zoneSpanningDistance > 0) {
    values.zoneOverlayHighlightTarget = 1;
  }
  return values;
}

export function getConfigFingerprint() {
  return JSON.stringify(readConfig());
}

export function loadConfig() {
  console.log("FancyKZones: Loading config...");
  const values = readConfig();
  // keep the exported config object identity, utils.mjs imports it
  for (const key of Object.keys(config)) {
    delete config[key];
  }
  Object.assign(config, values);
  // zones come from the KWin tiling layouts, there are no layouts in the script config
  if (QML.root) {
    QML.root.config = config;
  }
  console.log("FancyKZones: Config loaded:", JSON.stringify(config));
}
