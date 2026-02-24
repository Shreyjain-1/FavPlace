# 📍 FavPlace — Favorite Places Tracker App

**FavPlace** is a Flutter application that allows users to capture and store their favorite places with photos and location details.
The app demonstrates integration of device camera, GPS location services, local SQLite storage, and permission handling to create a fully offline-capable place bookmarking experience.

---

## ❓ Problem Statement

Users often want a simple way to remember meaningful locations along with visual context.
FavPlace was built to explore how mobile apps can combine camera input, GPS tracking, and local storage to create a lightweight offline location journaling experience.

---

## ✨ Key Highlights

* 📸 Capture place photos using device camera
* 📍 Fetch real-time GPS location coordinates
* 💾 Offline storage using SQLite database
* 🔐 Runtime permission handling (Camera & Location)
* 📋 Display saved places in a clean list UI
* 🗺️ View detailed information for each saved place

---

## 🛠 Tech Stack

* **Framework:** Flutter
* **Language:** Dart
* **State Management:** Riverpod
* **Database:** SQLite
* **Device Features:** Camera & GPS
* **APIs:** Location API
* **IDE:** VS Code / Android Studio

---

## 🧩 Features

* Add new places with photo and title
* Automatically capture location via GPS
* Persist data locally for offline usage
* Permission handling for camera and location access
* View list of saved places
* Detailed place screen with image and coordinates

---

## 📸 Screenshots

<table>
  <tr>
    <td align="center">
      <img width="275" height="600" alt="image" src="https://github.com/user-attachments/assets/eaca3e2c-58ed-4f02-b71d-691be57864c9" /><br/>
      <b>Places List</b>
    </td>
    <td width="40"></td>
    <td align="center">
      <img width="273" height="610" alt="image" src="https://github.com/user-attachments/assets/c26fb024-7ea7-4eaf-8b4c-2328f8e1be14" /><br/>
      <b>Add New Place</b>
    </td>
    <td width="40"></td>
    <td align="center">
      <img width="276" height="603" alt="image" src="https://github.com/user-attachments/assets/4c0edfd0-2a89-48e9-9f1a-67681f796964" /><br/>
      <b>Place Detail</b>
    </td>
  </tr>
</table>

---

## 🏗 How It Works

1. User captures a photo using camera
2. GPS coordinates are retrieved via Location API
3. Place data is stored locally in SQLite
4. Riverpod manages app state and updates UI
5. Saved places are displayed in a list view
6. Users can view detailed information for each place

---

## 📂 Project Structure

```id="djdf5b"
lib/
│
├── modals/
│   └── place.dart
│
├── providers/
│   └── user_places.dart
│
├── screens/
│   ├── add_screen.dart
│   ├── place_detail.dart
│   └── place_list.dart
│
├── widgets/
│   ├── image_input.dart
│   ├── location_input.dart
│   └── place_list_widget.dart
│
└── main.dart
```

---

## ⚙️ Installation & Setup

### 1️⃣ Clone the repo

```bash id="pk2zn2"
git clone https://github.com/Shreyjain-1/FavPlace.git
```

### 2️⃣ Install dependencies

```bash id="mdie4n"
flutter pub get
```

### 3️⃣ Run the project

```bash id="5du6a4"
flutter run
```

---

## 🎯 Purpose of the Project

This project was built to:

* Learn Flutter device integration (Camera & Location)
* Understand offline-first data storage using SQLite
* Implement runtime permission handling
* Practice Riverpod state management
* Build a real-world utility app for location bookmarking

---

## 🚀 Future Improvements

* Map preview for saved locations
* Edit/Delete saved places
* Cloud backup & sync
* Place categorization
* Share saved places

---

## 👨‍💻 Author

**Shrey Jain**

* GitHub: https://github.com/Shreyjain-1

---

⭐ If you like this project, consider giving it a star!
