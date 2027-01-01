# 🏥 BioTrack - IoT Health Monitoring Prototype

[![Flutter](https://img.shields.io/badge/Flutter-3.24+-blue.svg)](https://flutter.dev/)
[![ESP32](https://img.shields.io/badge/ESP32-Firmware-green.svg)](https://www.espressif.com/en/products/socs/esp32)
[![AWS IoT](https://img.shields.io/badge/AWS-IoT_Core-orange.svg)](https://aws.amazon.com/iot-core/)
[![Firebase](https://img.shields.io/badge/Firebase-Firestore-yellow.svg)](https://firebase.google.com/products/firestore)
![Status](https://img.shields.io/badge/Status-Student_prototype-lightgrey.svg)

> **An ESP32 reads body sensors, sends the data to the cloud, and a Flutter app in English and Arabic shows the results.** Built as an electronics engineering graduation project.

> ⚠️ This is not a medical device. Don't use it for health decisions. The original cloud backend has been shut down, so connect the project to your own accounts to run it.

---

## 📋 Table of Contents

- [At a Glance](#at-a-glance)
- [System Architecture](#system-architecture)
- [Real and Simulated Readings](#readings)
- [Components](#components)
- [Getting Started](#getting-started)
- [API and Topics](#api)
- [Security](#security)
- [Known Limitations](#limitations)
- [Project Structure](#project-structure)
- [Team](#team)

---

<a id="at-a-glance"></a>

## 🎯 At a Glance

| | |
|---|---|
| 📟 **Hardware** | ESP32 with temperature, weight, bioimpedance and pulse sensors |
| 🔌 **Custom board** | [BioScan AD5941](https://github.com/SecArt1/BioScan-AD5941-Two-Layer-PCB-Module), a two-layer bioimpedance PCB |
| ☁️ **Cloud** | Firebase, plus an AWS IoT Core and Lambda bridge |
| 📱 **App** | Flutter, English and Arabic, with Firebase login |
| 🧰 **Languages** | C++, Dart, JavaScript, PowerShell |

---

<a id="system-architecture"></a>

## 🏗️ System Architecture

The project has two ways of getting data to the cloud:

```mermaid
graph LR
    subgraph Device["📟 ESP32"]
        M[Main firmware]
        A[AWS IoT module]
    end
    subgraph AWS["☁️ AWS"]
        I[IoT Core] --> R[IoT rules] --> L[Lambda]
    end
    subgraph Firebase["🔥 Firebase"]
        C[Cloud Functions] --> D[(Firestore)]
    end
    M -->|HTTPS| C
    A -->|MQTT over TLS| I
    L --> D
    D --> F[📱 Flutter app]
```

1. **Main firmware → Firebase:** reads the sensors and sends the data over HTTPS to Cloud Functions.
2. **AWS IoT module → Lambda:** a separate module that tests the MQTT route using simulated values. The main firmware doesn't call it yet.

---

<a id="readings"></a>

## 🔬 Real and Simulated Readings

| Reading | Hardware | Main firmware |
|---|---|---|
| 🌡️ Temperature | DS18B20 | ✅ Read from the sensor, with a calibration offset |
| ⚖️ Weight | Load cell with HX711 | ✅ Read from the sensor |
| ⚡ Bioimpedance | AD5940/AD5941 | ✅ Read from the sensor at 10 kHz |
| ❤️ Heart rate and SpO2 | MAX30102 | 🧪 Finger detection is real, the values are **simulated** |

---

<a id="components"></a>

## 🔧 Components

### 📟 ESP32 Firmware
**Location:** `esp32_firmware/`
- Sensor drivers, calibration and range checks
- Local storage and a retry queue for failed uploads
- Serial test menu for checking each sensor alone
- Over-the-air update support

### ☁️ AWS Bridge
**Location:** `aws-lambda/`
- Lambda function (Node.js 18) that validates MQTT messages and writes them to Firestore
- CloudFormation template for the IoT policy, rules, Lambda and API Gateway
- Alerts for abnormal temperature and heart rate values

### 🔥 Firebase Backend
**Location:** `functions/`, `firestore.rules`
- Cloud Functions that receive readings, heartbeats and alerts
- Daily summary job
- Authentication and Firestore

### 📱 Flutter App
**Location:** `lib/`
- Sign-up, login and profile
- Test screens, past results and charts
- English and Arabic, light and dark themes

---

<a id="getting-started"></a>

## 🚀 Getting Started

### Prerequisites
- Flutter with Dart 3.5.4 or later
- PlatformIO
- Your own Firebase project
- An AWS account (only for the AWS route)

### 1. Clone the repository
```bash
git clone https://github.com/SecArt1/Bio-Track.git
cd Bio-Track
```

### 2. Run the app
Set up Firebase first, using [FIREBASE_SETUP.md](docs/FIREBASE_SETUP.md).
```bash
flutter pub get
flutter run
```

### 3. Flash the ESP32
In `esp32_firmware/include/`:
- Copy `config_template.h` to `config.h` and add your settings
- Copy `aws_certificates_template.h` to `aws_certificates.h` and add your certificates

```bash
cd esp32_firmware
pio run --target upload
pio device monitor
```

---

<a id="api"></a>

## 📊 API and Topics

| Route | Type | Purpose |
|---|---|---|
| `receiveSensorData` | Cloud Function | Receives sensor readings |
| `deviceHeartbeat` | Cloud Function | Tracks whether a device is online |
| `processAlert` | Cloud Function | Handles alerts from the device |
| `GET /health` | Lambda | Health check |
| `POST /device/command` | Lambda | Sends a command to an online device |
| `biotrack/device/{id}/telemetry` | MQTT | Sensor data |
| `biotrack/device/{id}/status` | MQTT | Device status |
| `biotrack/device/{id}/commands` | MQTT | Commands to the device |

---

<a id="security"></a>

## 🔒 Security

- 🔐 The AWS IoT module connects over TLS with its own X.509 certificate.
- 👤 User profiles can only be read or changed by their owner.
- 🙈 Local settings and certificates are ignored by git.

> 🧯 **Lesson learned:** an earlier version of this repository included a Firebase key, a device key and Wi-Fi settings. I shut down the backend, removed them from the branch history and added ignore rules so they can't be committed by accident.

---

<a id="limitations"></a>

## 🚧 Known Limitations

- [ ] Heart rate and SpO2 need a real peak-detection algorithm
- [ ] Several Firestore collections only check that a user is signed in, and need per-user ownership checks
- [ ] Over-the-air updates don't verify the server certificate
- [ ] The MQTT module needs connecting to the real sensors
- [ ] The app doesn't build from this repository yet: `lib/pages/device_pairing_screen.dart` and `lib/services/aws_iot_service.dart` are missing
- [ ] Automated tests cover one app screen, and only two of the four Lambda test groups pass against the mock database

---

<a id="project-structure"></a>

## 📁 Project Structure

```
Bio-Track/
├── 📟 esp32_firmware/      # Firmware (PlatformIO, C++)
│   ├── include/           # Headers and settings templates
│   ├── src/               # Sensors, networking, updates
│   └── test/              # Blood pressure test sketch
├── ☁️ aws-lambda/          # MQTT to Firestore bridge
│   ├── deployment/        # CloudFormation and deploy scripts
│   ├── docs/              # Step-by-step deployment guide
│   └── tests/             # Test events and scripts
├── 🔥 functions/           # Firebase Cloud Functions
├── 📱 lib/                 # Flutter app
│   ├── Auth/              # Login state
│   ├── l10n/              # English and Arabic text
│   ├── models/            # User model
│   ├── pages/             # Screens
│   └── services/          # User service
├── 📜 scripts/             # Deployment and test scripts
└── 📚 docs/                # Setup and testing guides, sample data
```

---

<a id="team"></a>

## 👥 Team

[Mohamed Elawady](https://github.com/SecArt1) was responsible for the entire backend (Firebase and AWS) and the circuit board design.

The project was built together with:

- Aya Aymen Mansour Elsalamony
- Aya Abbas Mohamed Abbas
- Tuqa Elsaeed Ibrahim Elsaeed
- Haneen Mohamed Siyaam
- AbdELRhman Elsayed Ali Hefny
- Abdelrahman Elsayed Mohamed Hamouda
- Abdelrahman Fawzy Abdelrahman Mohamed
- Mohamed Sabry Elsaadwi

Supervised by Dr. Amira El-sonbaty.

---

<div align="center">

**Team graduation project** · Higher Institute of Engineering and Technology, New Damietta

</div>
