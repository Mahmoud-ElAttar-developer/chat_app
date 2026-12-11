# 💬 Chat App

A modern, real-time messaging mobile application built with **Flutter** and **Supabase**, designed with clean **MVVM Architecture** and scalable state management.

---

## ✨ Features
- **User Authentication:** Secure sign-up, login, and logout powered by Supabase Auth.
- **Real-Time Messaging:** Instant message delivery and live updates using Supabase Realtime Streams.
- **User Discovery:** Browse registered users and start one-on-one conversations effortlessly.
- **Clean Architecture:** Strict separation of concerns following the **MVVM** pattern and Feature-First folder structure.

---

## 🛠️ Tech Stack & Architecture
- **Framework:** Flutter & Dart
- **Backend & Database:** Supabase (Auth, PostgreSQL, Realtime)
- **Architecture:** MVVM (Model - View - ViewModel) + Feature-First Structure
- **State Management:** BLoC / Cubit (`flutter_bloc`)
- **Dependency Injection:** `get_it`

---

## 📂 Project Structure
```text
lib/
├── core/
│   ├── theme/          # App colors and global theme
│   ├── utils/          # Service locator (GetIt)
│   └── widgets/        # Reusable custom widgets
└── features/
    ├── auth/           # Login & Register (data, view_models, views)
    └── chat/           # Users list & Real-time messages (data, view_models, views)
```

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```
