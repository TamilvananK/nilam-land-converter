# Nilam Land Converter

An offline-first Android app & Progressive Web App (PWA) for converting **Tamil Nadu** and **Indian regional land measurements** — built for quick real-estate, Patta/Chitta, and plot-area calculations with zero ads and zero tracking.

- **Live Web App (PWA):** Enable GitHub Pages (`Settings → Pages → main / docs`) to run it live at `https://tamilvanank.github.io/nilam-land-converter/`
- **Android APK:** Download `releases/NilamLandConverter-v1.0.0.apk` (Android 7.0+, 100% offline, no special permissions)

## Features

- **Tamil Nadu Local Units (Default):** Cent (`சென்ட்`), Ground (`கிரவுண்ட்`), Kuzhi (`குழி`), Maa (`மா`), Veli (`வேலி`), Patta/Chitta Hectare & Are (`ஹெக்டேர் / ஏர்`), Acre, Sq. Feet, Sq. Meter, and Sq. Yard.
- **All-India Regional Presets:** Guntha, Ankanam, Sq. Link (South India), Marla, Kanal, Pucca Bigha, Biswa (North India), and Decimal, Katha, Bigha, Chatak (East India).
- **Patta / Chitta Decoder:** Convert `Hectare · Are` directly into Cents, Grounds, and Sq. Feet.
- **Plot Dimensions Calculator:** Compute area for both rectangular (`L × W`) and 4-sided irregular plots (`((N+S)/2) × ((E+W)/2)`) in Feet, Meters, Yards, or Survey Links with a live SVG preview.
- **Land Rate & Cost Estimator:** Calculate total land value in ₹ (Lakhs & Crores) and equivalent per-unit rates.

## Repository Structure

```text
nilam-land-converter/
├── docs/          # Ready-to-host GitHub Pages PWA (offline-capable on Android & iOS)
├── android/       # Android source code (Manifest, MainActivity.java, resources, build_apk.sh)
├── releases/      # Signed Android APK (v1.0.0)
├── LICENSE        # MIT License
└── README.md
```

## Quick Reference (Tamil Nadu Standard)

| Unit | Equivalent |
| :--- | :--- |
| **1 Ground** (கிரவுண்ட்) | 2,400 sq ft (5.51 Cents) |
| **1 Cent** (சென்ட்) | 435.6 sq ft (40.47 sq m) |
| **1 Kuzhi** (குழி) | 144 sq ft (12 ft × 12 ft) |
| **1 Maa** (மா) | 100 Kuzhi (14,400 sq ft) |
| **1 Veli** (வேலி) | 20 Maa (6.61 Acres) |
| **1 Are** (ஏர் — Patta) | 100 sq m (2.471 Cents) |
| **1 Acre** (ஏக்கர்) | 100 Cents (43,560 sq ft) |

## Build the APK Locally

Requires OpenJDK 17+ and Android SDK (`platforms;android-34` and `build-tools;34.0.0`):

```bash
cd android
ANDROID_HOME=~/android-sdk bash build_apk.sh
```

## License

Released under the [MIT License](LICENSE) — Copyright (c) 2026 Tamilvanan K (`Tamilvanank`).
