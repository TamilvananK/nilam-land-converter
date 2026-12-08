# Nilam Land Converter (v1.1.0)

An offline-first Android app & Progressive Web App (PWA) for converting **Tamil Nadu** and **Indian regional land measurements** — built for quick real-estate, Patta/Chitta, plot-area, and registration cost calculations with zero ads and zero tracking.

- **Live Web App (PWA):** https://tamilvanank.github.io/nilam-land-converter/
- **Android APK:** `releases/NilamLandConverter-v1.1.0.apk` (Android 7.0+)

## What's New in v1.1.0

- **Tamil / English UI Toggle (`தமிழ் / EN`)** + **Dark Mode (`🌙 / ☀️`)**
- **District Kuzhi (144 vs 145.2 sq ft)** & **State Bigha** selector (UP/RJ, WB/Assam, Bihar, Gujarat, MP)
- **Exact Irregular Plot Mode:** Optional Diagonal input using **Heron's formula** (with impossible-diagonal guard) alongside the surveyor average-sides approximation
- **TN Stamp Duty & Registration Estimator:** Defaults to Tamil Nadu (`7%` Stamp Duty + `2%` Registration) with presets for KA/MH, KL, or custom `%`
- **1-Tap WhatsApp Share** on Convert, Plot Area, and Rate tabs
- **Map Plot Measurer Tab:** Tap plot corners on OpenStreetMap (online mode; all other tabs remain 100% offline)
- **Interactive History:** Tap any saved conversion to reload it or delete individual items
- **Bug Fixes:** Safe non-negative input clamping (`Math.max(0, ...)`) and adaptive `"any maskable"` PWA icons

## License

Released under the [MIT License](LICENSE) — Copyright (c) 2026 Tamilvanan K (`Tamilvanank`).
