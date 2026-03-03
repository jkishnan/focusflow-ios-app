# FocusFlow – iOS Habit Tracking App

FocusFlow is a SwiftUI-based habit tracking application designed using MVVM architecture with a focus on clean separation of concerns, testability, and CI readiness.

This project demonstrates production-style iOS development combined with UI automation and CI integration.

---

## 🚀 Features

- Add, toggle, and complete habits
- Dynamic streak calculation logic
- Local notifications using `UNUserNotificationCenter`
- Clean MVVM architecture
- Card-based modern SwiftUI UI
- Accessibility identifiers for deterministic UI testing
- UI Automation using XCTest
- CI-ready structure (GitHub Actions compatible)

---

## 🏗 Architecture

The app follows MVVM architecture:


FocusFlow
├── Models
│ └── Habit.swift
├── ViewModels
│ └── HabitViewModel.swift
├── Services
│ └── NotificationManager.swift
├── Views
│ └── ContentView.swift
├── FocusFlowUITests
│ └── HabitTests.swift


### Key Principles:
- Business logic separated from UI
- Service layer for system integrations
- Test-friendly structure
- Scalable folder organization

---

## 🔔 Notifications

- Requests user permission on launch
- Schedules repeating notifications based on habit interval
- Cancels notifications when habit is disabled

---

## 🧪 Testing

### UI Automation
- XCTest-based UI tests
- Accessibility identifiers for stable element targeting
- Automated habit creation validation

---

## 🛠 Tech Stack

- Swift
- SwiftUI
- XCTest
- UserNotifications Framework
- Git
- GitHub

---

## 📈 Future Improvements

- Persistent storage (UserDefaults / SwiftData)
- Unit tests for ViewModel logic
- GitHub Actions CI workflow
- Background task enhancements
- Performance testing metrics

---

## 🎯 Purpose

This project demonstrates:

- iOS architecture fundamentals
- State management using ObservableObject
- Local notification integration
- UI automation testing discipline
- Clean Git workflow practices

Designed as a portfolio project for iOS / SDET-focused roles.
