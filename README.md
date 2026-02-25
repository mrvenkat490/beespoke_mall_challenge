# Beespoke Mall - Product Discovery App 🚀

A robust Flutter application built as part of the Beespoke Mall Build Challenge. This app demonstrates high-quality mobile engineering practices, including REST API integration, reactive state management, and local data persistence.

---

## 📱 Features

### 1. Product Feed & API Integration
- Fetches real-time product data from `FakeStoreAPI`.
- Implements asynchronous data fetching with proper loading states.
- High-quality image rendering using `Image.network`.

### 2. User Interaction & Persistence (Likes/Dislikes)
- Users can toggle "Like" on products.
- State is managed reactively across screens.
- **Persistence:** Uses `Shared Preferences` to ensure that likes are saved even after the app is completely closed or restarted.

### 3. In-App Browser & History Tracking
- Features an internal browser powered by `webview_flutter`.
- Tracks user browsing history automatically when a product is viewed in the browser.
- **History UI:** A dedicated browsing history log accessible via the Home screen (Bottom Sheet).

---

## 🏗️ Architecture & Technical Choices

### State Management: **Provider**
- **Why?** I chose the Provider pattern for its efficiency and simplicity. It allows for a clean separation between the Business Logic (Providers) and the UI (Screens), making the code highly maintainable and testable.

### Local Storage: **Shared Preferences**
- **Why?** For lightweight data like "Liked IDs" and "Browsing History," Shared Preferences is faster and more efficient than a full SQL database.

### Project Structure
```text
lib/
├── models/         # Data structures (Product class)
├── providers/      # Business logic & State management
├── screens/        # UI Layers (Home, Details, Browser)
├── services/       # API Calling logic (HTTP client)
└── main.dart       # App entry point & Provider initialization
🛠️ Installation & Setup
Clone the project:

Bash
git clone [https://github.com/mrvenkat490/beespoke_mall_challenge.git](https://github.com/mrvenkat490/beespoke_mall_challenge.git)
Navigate to the directory:

Bash
cd beespoke_mall/beespoke_mall
Install dependencies:

Bash
flutter pub get
Run the application:

Bash
flutter run
🚀 Future Enhancements (With More Time)
If I had more time, I would implement the following:

Search & Filtering: Allow users to filter products by category (Electronics, Jewelry, etc.).

Caching: Implement CachedNetworkImage to reduce API data usage and improve performance.

Unit Testing: Add automated tests for the Provider logic and API service.

Animations: Add hero animations when transitioning from the list to the details screen.

⏳ Time Spent
Total Time: Approximately 5.5 hours.

Breakdown: 1.5h (UI/Setup), 1h (API/Models), 1.5h (State/Persistence), 1.5h (WebView/History & Debugging).

👤 Author
Venkat

GitHub: @mrvenkat490
