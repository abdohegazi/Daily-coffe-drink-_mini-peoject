# ☕ Daily Drink Coffee - Counter App

A clean, modular Flutter application designed to track daily coffee intake against a daily target of 5 cups. The app features dynamic motivational feedback and a responsive, minimal Material UI[cite: 1, 2, 3].

## ✨ Features

* **Daily Goal Tracker:** Displays a clear daily target (`5 Cups per day`) with an intuitive top banner.
* **Interactive Counter:** Easily increment (`+cup`), decrement (`-cup`), or reset (`Reset`) the daily cup count[cite: 1, 3].
* **Dynamic Motivational Messages:** Automatically updates the status message based on the current cup count (e.g., *"Start your first cup!"*)[cite: 2, 3].
* **Modular Architecture:** Built with clean separation of concerns between business logic, reusable custom buttons, and isolated state updates.

## 🏗️ Project Structure

```text
lib/
├── main.dart               # App entry point
├── screen.dart             # Main UI layout assembling the counter and action buttons
├── displaycupcount.dart    # Stateful counter display card with isolated state updates
├── buttom.dart             # Reusable custom button widget with callback support
└── logic_cupcoffe.dart     # Business logic handling count operations and motivational messages
