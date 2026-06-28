<div align="center">

<img src="https://avatars.githubusercontent.com/u/14101776?s=200&v=4" width="120" alt="Flutter Logo"/>

# Flutter Modular Boilerplate

### 🚀 A Production-Ready Flutter Boilerplate for Building Clean, Scalable & Local-First Mobile Applications

<p align="center">

A reusable Flutter foundation designed with **Modular Architecture**, **Riverpod**, **GetIt**, **Isar**, and **Clean Architecture** principles.

Build applications faster without sacrificing scalability, maintainability, or code quality.

</p>

---

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![Architecture](https://img.shields.io/badge/Clean-Architecture-success)
![State](https://img.shields.io/badge/Riverpod-State%20Management-blue)
![DI](https://img.shields.io/badge/GetIt-Dependency%20Injection-orange)
![Database](https://img.shields.io/badge/Isar-Local%20Database-purple)
![Platform](https://img.shields.io/badge/Android-Ready-green?logo=android)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

</div>

---

# 📖 Overview

This project is a **Flutter Modular Boilerplate** built for creating modern mobile applications using a clean, scalable, and feature-oriented architecture.

It is **not an application template** with business features.

Instead, it provides a solid foundation that can be reused across multiple projects while maintaining a consistent development experience.

The architecture is designed around:

- Clean Architecture
- Modular Feature Structure
- Local-First Development
- Future API Integration
- Reusable UI Components
- Independent Business Modules
- Scalable State Management

---

# ✨ Features

- 🧱 Clean Architecture
- 🧩 Feature-Based Modular Structure
- 🎯 Riverpod State Management
- 📦 GetIt Dependency Injection
- 💾 Isar Local Database
- 🌍 Internationalization (i18n)
- 🎨 Light & Dark Theme
- 🧭 GoRouter Navigation
- 🪄 Reusable UI Components
- 📱 Responsive Mobile Layout
- ⚡ Local-First Architecture
- 🔄 API Ready
- 🧪 Test-Friendly Structure
- 📁 Organized Folder Structure
- 🚀 Production Ready

---

# 🏗️ Project Architecture

```

Presentation
│
▼
Application
│
▼
Domain
│
▼
Data
│
▼
Local Database / Future API

```

Each layer has a single responsibility.

Business logic never depends on UI.

UI never depends on database implementations.

---

# 📂 Folder Structure

```

lib/

├── app/
│   ├── config/
│   ├── router/
│   ├── theme/
│   ├── localization/
│   └── bootstrap/
│
├── core/
│   ├── constants/
│   ├── database/
│   ├── services/
│   ├── helpers/
│   ├── widgets/
│   ├── utils/
│   └── extensions/
│
├── features/
│   └── feature_name/
│       ├── presentation/
│       ├── application/
│       ├── domain/
│       └── data/
│
├── shared/
│
└── main.dart

```

---

# 🧩 Layer Responsibilities

## 🎨 Presentation

- Screens
- Widgets
- Dialogs
- Navigation
- UI Components

No business logic.

---

## ⚙️ Application

- Controllers
- Providers
- State Management
- Use Cases

Coordinates application flow.

---

## 🧠 Domain

- Entities
- Repository Contracts
- Business Rules

Pure Dart.

Framework independent.

---

## 💾 Data

- Local Database
- Repository Implementations
- DTOs
- Mappers
- Storage

Responsible for data persistence.

---

# 🔄 Data Flow

```

UI

↓

Provider

↓

Use Case

↓

Repository

↓

Local Database

↓

Repository

↓

Provider

↓

UI

```

The flow is always one direction.

---

# 🎯 Design Principles

- Single Responsibility Principle
- Separation of Concerns
- Modular Architecture
- Dependency Inversion
- Feature Isolation
- Composition over Inheritance
- Reusable Components
- Local-First Development

---

# 📦 State Management

Riverpod is responsible for:

- Screen State
- Feature State
- UI Updates
- Business Flow

---

# 🔧 Dependency Injection

GetIt is used only for application-wide services.

Examples:

- Database
- Logger
- Configuration
- Shared Services
- Local Storage
- Backup Service

Feature state should remain inside Riverpod.

---

# 💾 Local Storage

Default architecture is local-first.

Recommended storage:

- Isar Database

The application should work completely offline.

Future APIs can be integrated without changing the UI layer.

---

# 🎨 Design System

The boilerplate includes a centralized design system.

- Color Tokens
- Typography
- Radius
- Spacing
- Icons
- Shadows
- Elevation
- Shared Components

Every screen should consume these tokens.

Never hardcode design values.

---

# 🌍 Localization

Supports multilingual applications.

Recommended structure:

```

assets/l10n/

en.arb

hi.arb

```

All user-facing text should come from localization files.

---

# 🌗 Theme

Supports:

- Light Theme
- Dark Theme

Theme values should be centralized.

Never hardcode colors inside widgets.

---

# 🧪 Testing

Recommended test structure:

```

test/

widgets/

providers/

repositories/

services/

integration/

```

Business logic should always be testable independently.

---

# 🚀 Development Workflow

1. Create Feature
2. Create Domain Models
3. Create Repository Contract
4. Create Repository Implementation
5. Create Use Cases
6. Create Providers
7. Build UI
8. Test Feature
9. Integrate Navigation

Follow this workflow for every feature.

---

# 📏 Coding Standards

- Small files
- Meaningful names
- One responsibility per class
- Reusable widgets
- Strong typing
- Consistent formatting
- Clear folder organization
- Avoid duplicate logic

---

# ⚠️ Development Rules

- Never place business logic inside widgets.
- Never access the database directly from the UI.
- Keep modules independent.
- Communicate through repository contracts.
- Prefer composition over duplication.
- Keep features isolated.
- Build for scalability.
- Write reusable code.

---

# 🔮 Future Ready

The architecture is designed for future expansion.

Possible integrations:

- REST APIs
- GraphQL
- Authentication
- Cloud Sync
- Push Notifications
- Background Services
- Analytics
- Crash Reporting

No architectural changes should be required.

---

# 🛠️ Recommended Stack

| Technology | Purpose |
|------------|---------|
| Flutter | UI Framework |
| Dart | Programming Language |
| Riverpod | State Management |
| GetIt | Dependency Injection |
| GoRouter | Navigation |
| Isar | Local Database |
| Flutter Localizations | Internationalization |

---

# 🤝 Contributing

Contributions are welcome.

Before submitting changes:

- Follow the project architecture.
- Keep features modular.
- Write reusable code.
- Maintain clean folder structure.
- Avoid unnecessary dependencies.

---

# 📜 License

This project is released under the MIT License.

---

<div align="center">

### ❤️ Built with Flutter

**Clean Architecture • Modular Design • Local-First • Production Ready**

</div>
