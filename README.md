# 📤 Share Sheet
A SwiftUI example showing how to present the iOS Share Sheet (UIActivityViewController) to share text, images, and URLs.

---

## 🤔 What this is
This project demonstrates how to trigger the native iOS Share Sheet from a SwiftUI app using UIActivityViewController wrapped in a UIViewControllerRepresentable. It covers sharing different content types — text, URLs, and images — and customizing the activity list. A quick drop-in reference for adding sharing to any SwiftUI app.

## ✅ Why you'd use it
- **UIActivityViewController bridge** — Shows the correct way to wrap UIActivityViewController for use in SwiftUI
- **Multiple share types** — Demonstrates sharing plain text, URLs, and UIImage in a single share sheet call
- **Activity customization** — Shows how to exclude specific activity types and add custom activities

## 📺 Watch on YouTube
[![Watch on YouTube](https://img.shields.io/badge/YouTube-Watch%20the%20Tutorial-red?style=for-the-badge&logo=youtube)](https://youtu.be/kMRVYl2m6TA)

> This project was built for the [NoahDoesCoding YouTube channel](https://www.youtube.com/@NoahDoesCoding97).

---

## 🚀 Getting Started

### 1. Clone the Repo
```bash
git clone https://github.com/NDCSwift/ShareSheet.git
cd ShareSheet
```

### 2. Open in Xcode
Double-click `ActivityViewExample1.xcodeproj`.

### 3. Set Your Development Team
In Xcode: **TARGET → Signing & Capabilities → Team** — select your team.

### 4. Update the Bundle Identifier
Change `com.example.MyApp` to a unique reverse-domain ID.

## 🛠️ Notes
- The Share Sheet works in the Simulator but has limited activity options compared to a real device.
- If you see a code signing error, verify Team and Bundle ID are set.

## 📦 Requirements
- Xcode 15+
- iOS 16+

📺 [Watch the guide on YouTube](https://youtu.be/kMRVYl2m6TA)
