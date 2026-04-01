# Debounce in SwiftUI

A clean, modern iOS application demonstrating how to efficiently debounce network requests in SwiftUI. 

This project explores how to prevent API spamming while a user is typing by utilizing native Swift Concurrency to create a "smart" search bar. Instead of firing off a request for every single keystroke, the app waits for the user to pause before fetching data from the [Datamuse API](https://www.datamuse.com/api/).

## ✨ Key Features

- **Native Debouncing:** Uses SwiftUI's built-in `.task(id:)` modifier and `Task.sleep` to cleanly cancel and delay search requests.
- **Smart Data Fetching:** Integrates with the live Datamuse API to fetch and display phonetic matches.
- **Modern Concurrency:** Built entirely with `async/await` for clean, readable background networking.
- **State Management:** Uses the lightweight iOS 17 `@Observable` macro to power the ViewModel.
- **Custom JSON Parsing:** Demonstrates how to map API responses to Swift structs using explicit `CodingKeys`.

## 🧠 What is Debouncing?

**The Problem:** If a user types "Apple", a standard app might fire 5 separate network requests (A, Ap, App, Appl, Apple) in one second. This wastes bandwidth, drains battery, and can trigger API rate limits.

**The Solution:** Debouncing starts a tiny invisible timer (e.g., 0.5 seconds) after every keystroke. If the user types another letter before the timer finishes, the old timer is cancelled and a new one starts. 
*The network request is only fired when the user stops typing for half a second.*

## 📂 Project Structure

- **Model:** `DatamuseModel.swift` - Defines the data structure expected from the API and how to safely decode it.
- **ViewModel:** `DataMuseViewModel.swift` - The brain of the app that manages the fetching logic, the `loading` state, and sorts the incoming scores.
- **Views:**
  - `HomeScreenView.swift`: Contains the custom `SearchBar` component.
  - `ResultsListView.swift`: Holds the visual list and houses the core `.task(id:)` debounce logic.

## 🚀 Getting Started

1. Clone or download this repository.
2. Open `Debounce.xcodeproj` in Xcode 15 or later.
3. Select an iOS Simulator and hit **Run** (Command + R).
4. Start typing in the search bar to see debouncing in action!
