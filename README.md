# BioTrack

A health-monitoring prototype built as an engineering graduation project. An ESP32 reads body sensors and sends the data to the cloud, and a Flutter app shows it.

**This is a student prototype, not a medical device. Don't use it for health decisions.**

The original AWS and Firebase backend has been shut down. To run the project, connect it to your own accounts.

## How it works

```mermaid
graph LR
    S[Sensors] --> E[ESP32]
    E -->|MQTT over TLS| I[AWS IoT Core]
    I --> L[Lambda]
    L --> F[Firestore]
    F --> A[Flutter app]
```

## What is measured and what is simulated

| Reading | Hardware | Status |
|---|---|---|
| Temperature | DS18B20 | Read from the sensor, with a calibration offset |
| Weight | Load cell with HX711 | Read from the sensor |
| Bioimpedance | AD5940/AD5941 | Read from the sensor at 10 kHz |
| Heart rate and SpO2 | MAX30102 | The sensor detects a finger, but the values are **simulated** |

The separate `aws_iot_main.cpp` module uses simulated values for every reading, to test the cloud path without hardware.

## Repository layout

| Folder | Contents |
|---|---|
| `esp32_firmware/` | Firmware (PlatformIO, C++) |
| `aws-lambda/` | Lambda function that passes IoT messages to Firestore |
| `functions/` | Firebase Cloud Functions |
| `lib/` | Flutter app |
| `scripts/` | Deployment and test scripts |
| `docs/` | Setup and deployment guides |

The sensor board is in its own repository: [BioScan AD5941](https://github.com/SecArt1/BioScan-AD5941-Two-Layer-PCB-Module).

## Running it

**App:** set up your own Firebase project (see `docs/FIREBASE_SETUP.md`), then:

```bash
flutter pub get
flutter run
```

**Firmware:** copy `esp32_firmware/include/config_template.h` to `config.h` and add your own settings. Copy `aws_certificates_template.h` to `aws_certificates.h` and paste in your own AWS IoT certificates. Git ignores both copies. Then:

```bash
cd esp32_firmware
pio run --target upload
```

## Security

- The device connects to AWS IoT Core over TLS with its own X.509 certificate.
- Keys and certificates must never be committed. An earlier version of this repository included a Firebase key, a device key and Wi-Fi settings. They were removed from the history.

## Known limitations

- Heart rate and SpO2 still need a real peak-detection algorithm.
- Several Firestore collections only check that a user is signed in. They need per-user ownership checks before the app holds real data.
- Over-the-air updates don't verify the server certificate yet.
- There are no meaningful automated tests yet.
