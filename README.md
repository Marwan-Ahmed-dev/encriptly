# ENCRIPTLY // 🔒

**Encriptly** is a high-performance, cyberpunk-themed cryptography application built with Flutter. It combines classical encryption methods with modern AI capabilities and interactive learning tools to provide a professional-grade environment for cryptanalysis and education.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Flutter](https://img.shields.io/badge/Flutter-SDK%20%5E3.10.1-02569B?logo=flutter)
![AI](https://img.shields.io/badge/AI-Gemini%202.5%20Flash-violet)

---

## 🚀 Key Features

### 🔐 Core Cryptography

- **Substitution Ciphers**: Real-time encryption and decryption for **Caesar** and **Vigenère** ciphers.
- **Transposition Ciphers**: Full implementation of the **Rail Fence** (Zig-Zag) method.
- **Mathematical Mode**: A specialized academic view with `A=0` indexing and explicit numeric outputs.

### 🤖 Intelligence & Vision

- **AI Assistant**: Leverages Google Gemini 2.5 Flash for advanced cryptanalysis, code analysis, and security advice.
- **Scan & Decrypt**: Read encrypted payloads from QR codes and barcodes via the device camera or gallery (`mobile_scanner`).

### 🎮 Gamified Learning

- **Learning Hub**: A cinematic, slide-based presentation module covering cryptographic protocols.
- **Challenge Mode**: Dedicated hard questions to test decryption speed.
- **Escape Room**: A high-pressure, 60-second countdown mode for decrypting messages under fire.

### 🛠️ Professional Tools

- **Cipher Playground**: Chain multiple encryption methods sequentially to build complex security layers.
- **Custom Cipher Builder**: Create unique substitution tables and share them via links or QR codes.
- **History Logs**: Persistent local storage of every operational step for later review.

---

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) (Dart)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **AI Engine**: [Google Generative AI](https://pub.dev/packages/google_generative_ai)
- **QR / Barcode**: [mobile_scanner](https://pub.dev/packages/mobile_scanner) & [google_mlkit_barcode_scanning](https://pub.dev/packages/google_mlkit_barcode_scanning)
- **Animations**: [Animated Text Kit](https://pub.dev/packages/animated_text_kit) & Custom Glassmorphic Shaders
- **Audio**: [Audioplayers](https://pub.dev/packages/audioplayers) for high-immersion soundscapes.

---

## ⚙️ Setup & Installation

### Prerequisites

- Flutter SDK (version ^3.10.1)
- Android Studio / VS Code
- A Gemini API Key from [Google AI Studio](https://aistudio.google.com/)

### Installation Steps

1. **Clone the repository**:

   ```bash
   git clone https://github.com/Marwan-Ahmed-dev/encriptly.git
   cd encriptly
   ```
2. **Configure Environment Variables**:
   Create a `.env` file in the project root:

   ```bash
   GEMINI_API_KEY=YOUR_ACTUAL_API_KEY_HERE
   ```
3. **Install Dependencies**:

   ```bash
   flutter pub get
   ```
4. **Run the Application**:

   ```bash
   flutter run
   ```

---

## 📂 Project Structure

```text
lib/
├── core/           # Theme definitions and constants
├── models/         # Data models
├── providers/      # State management (Provider)
├── services/       # Business logic (Ciphers, AI, history)
├── ui/
│   ├── screens/    # App pages (Home, Playground, etc.)
│   └── widgets/    # Reusable UI components (Metal Matrix, Scramble)
└── main.dart       # App entry point & configuration
```

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

[Download APK](https://www.mediafire.com/file/3062y8dq5s1men4/Encriptly.apk/file)