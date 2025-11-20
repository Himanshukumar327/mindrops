# Mindrops Giphy App

A simple and fast Flutter application built as part of the Mindrops technical round.  
The app uses the **TENOR API** to display trending GIFs and allows users to search any keyword with real-time results and infinite scrolling.

---

## 🚀 Features

### ✅ **Trending GIFs**
- App loads trending GIFs on launch.  
- Smooth grid layout with fast loading.

### ✅ **Search GIFs**
- Search bar works similar to WhatsApp GIF search.  
- Results update automatically as the user types.  
- Debounce logic added so API is not spammed.

### ✅ **Infinite Scroll**
- More GIFs load automatically when the user scrolls to the bottom.  
- Works for both Trending & Search results.

### ✅ **Responsive UI**
- Works on all screen sizes.  
- Clean layout & lightweight performance.

---

## 🛠️ Tech Stack

- **Flutter** (Dart)
- **Giphy REST API**
- **http** package
- **GetX (optional if used for state mgmt)**

---

## 📱 How to Run the Project

### 1️⃣ Install dependencies
```bash
flutter pub get
```

### 2️⃣ Run the app
```bash
flutter run
```

---

## 🔑 API Key (TENOR)
This app uses the public Giphy API key provided in the assignment document.  
You can replace it with your own key inside the controller/service file.

---

## 📦 Folder Structure (Short Overview)

```
lib/
 ├── controllers/
 ├── screens/
 └── main.dart
```

---

## 🎥 Demo Video (Required for Submission)

A demonstration video of the working app (trending, search, infinite scroll)  
has been recorded and can be viewed here:

👉 **Google Drive Video Link:** *https://drive.google.com/drive/folders/1nwW5LJHDYOr5RITGTOUx-QzlXukUp6aV*

---

## 🌐 Live Deployment

👉 **Hosted App Link:** *https://drive.google.com/file/d/10YgSxzEGCFiA4rMNryzfSFtTXGAFycFQ/view?usp=sharing*

---

## 📁 GitHub Repository

This is the official repository submitted for the Mindrops technical task.

---

## 👨‍💻 Author
**Himanshu Kumar**

---

## 📄 Notes
- This project is built specifically for the Mindrops technical assignment.  
- The app is clean, minimal, and focused purely on functionality required in the instructions.

