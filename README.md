# 🏆 Global Sports News Feed Tracker

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=Dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State_Management-Cubit_/_Bloc-purple?style=for-the-badge" alt="Cubit" />
  <img src="https://img.shields.io/badge/Network-Dio_Client-orange?style=for-the-badge" alt="Dio" />
</p>

A high-performance, robust cross-platform mobile application built with Flutter that serves as a real-time **Sports Publication Aggregate Pipeline**. The application delivers instant, high-precision sports journalism updates dynamically synchronized from a remote broadcast server.

Designed with an enterprise-grade architectural blueprint, this project strictly adheres to clean separation of concerns by isolating business logic layers from the user interface presentation elements, ensuring seamless data flow and exceptional maintainability.

---

## 🚀 Key Features

* **⚡ Asynchronous Live Sync:** Automatically dispatches network retrieval matrices to fetch the latest global sports coverage upon application bootstrap.
* **🛡️ Advanced HTML Content Sanitization:** Deploys internal Regular Expression (Regex) filters to clean raw incoming database payloads, stripping out markup clutter (like `<p>` tags) for a pristine corporate presentation.
* **📊 Reactive Architectural State Control:** Utilizes modern asynchronous stream states to cycle gracefully through `Initial`, `Loading`, `Loaded`, and `Error` modes without interface rendering distortion.
* **🔄 Manual Refresh Trigger:** Features an interactive AppBar lifecycle action (circular sync icon) allowing users to manually re-evaluate and hot-reload current data matrices.

---

## 🏗️ Tech Stack & Architecture Blueprint

This system is engineered for stability, scale, and clear data pipelines:

* **State Management:** Powered by **Cubit (Flutter Bloc Ecosystem)** to orchestrate predictable, unidirectional state emissions based on asynchronous network events.
* **Network Subsystem:** Powered by **Dio Client**, utilizing concrete HTTP GET transfer protocols to interface securely with the remote data source.
* **UI Presentations:** Implements fully reactive widgets utilizing `BlocBuilder` structures to redraw presentation components dynamically.

---

## 📁 Repository Directory Structure

```terminal
sports_news_cubit/
├── 📁 android/
├── 📁 ios/
└── 📁 lib/
    ├── 📁 cubit/
    │   ├── 📄 news_cubit.dart     # Orchestrates state machine lifecycle and event emissions
    │   └── 📄 news_state.dart     # Defines immutable operational states (Initial, Loading, Loaded, Error)
    ├── 📁 models/
    │   └── 📄 news_model.dart     # JSON telemetry deserialization and HTML sanitization factory
    ├── 📁 pages/
    │   └── 📄 news_page.dart      # Pure visual interface utilizing structural responsive cards
    ├── 📁 services/
    │   └── 📄 news_service.dart   # Dispatches HTTP networking pipelines to pull remote sports feeds
    └── 📄 main.dart               # Application root injector and BlocProvider bootstrap

    🛠️ Installation & Local Setup
📋 Prerequisites
Flutter SDK: Targeting iOS 18.0+ / Android API 33+

CocoaPods: Required for macOS/iOS building configurations

🧑‍💻 Author
Developer Identifier: Sri Wulandari

Academic Profile: Informatics Engineering (Teknik Informatika)