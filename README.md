# My Daily Planner 📅

A simple to-do app built with **Flutter** and **Dart**. My Daily Planner helps you organize your daily activities by allowing you to add tasks, set due dates, mark tasks as completed, and delete tasks when they are no longer needed.

Your tasks are stored locally on your device using **Hive**, so they remain saved even after you close the app.

## 📸 Screenshots

### Intro Screens

| Intro Page 1 | Intro Page 2 | Intro Page 3 |
|:---:|:---:|:---:|
| ![Intro Page 1](screenshots/introPage1.png) | ![Intro Page 2](screenshots/introPage2.png) | ![Intro Page 3](screenshots/introPage3.png) |

### App Screens

| Home Page | Tasks Page | Completed Tasks |
|:---:|:---:|:---:|
| ![Home Page](screenshots/homePage.png) | ![Tasks Page](screenshots/tasksPage.png) | ![Completed Tasks](screenshots/completedTasks.png) |

### Task Management

| Add Task Page | Delete Task Page |
|:---:|:---:|
| ![Add Task Page](screenshots/addTaskspage.png) | ![Delete Task Page](screenshots/deletePage.png) |

## ✨ Features

- **Intro Slides:** Onboarding screens with illustrations to introduce the app.
- **Add Tasks:** Easily create new tasks.
- **Due Dates:** Set optional due dates for your tasks.
- **Complete Tasks:** Tap a task to mark it as completed.
- **Delete Tasks:** Long-press a task to delete it with a confirmation prompt.
- **Dark Blue Theme:** A clean and attractive dark blue user interface.
- **Local Storage:** Tasks are saved on your device using Hive.
- **Persistent Data:** Your tasks remain saved even after closing and reopening the app.

## 🛠️ Built With

- [Flutter](https://flutter.dev/) – UI framework
- [Dart](https://dart.dev/) – Programming language
- [Hive](https://pub.dev/packages/hive) – Local database for storing tasks

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

Make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- An Android emulator or physical device

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/your-username/my-daily-planner.git
```

**2. Navigate to the project directory**

```bash
cd my-daily-planner
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

## 📂 Project Structure

```text
my-daily-planner/
│
├── screenshots/
│   ├── addTaskspage.png
│   ├── completedTasks.png
│   ├── deletePage.png
│   ├── homePage.png
│   ├── introPage1.png
│   ├── introPage2.png
│   ├── introPage3.png
│   └── tasksPage.png
│
├── lib/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 💾 Data Storage

The application uses **Hive**, a lightweight and fast local database, to store tasks directly on the device.

This allows users to access their saved tasks without needing an internet connection.

## 👨‍💻 Author

**Your Name**

- GitHub: [@your-username](https://github.com/your-username)

---

⭐ If you find this project useful, consider giving it a star!