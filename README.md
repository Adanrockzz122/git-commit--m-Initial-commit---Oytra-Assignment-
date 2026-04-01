# Oytra Internal App Assignment

## 📱 Features

### 1. Product Listing

* Fetches products from Firebase Firestore
* Displays name, price, and MOQ

### 2. Order System

* Select product and enter quantity
* MOQ validation implemented
* Customer type logic:

  * Dealer → 10% discount
  * Retail → normal price
* Total price calculation

### 3. Barcode Scanner

* Integrated using mobile_scanner
* Logic:

  * Even ending digit → Valid
  * Odd ending digit → Invalid

---

## 🛠️ Tech Stack

* Flutter
* Firebase Firestore
* Mobile Scanner

---

## ⚙️ Approach

* Built modular structure (models, services, screens)
* Used Firebase as backend for real-time data
* Focused on clean UI and functional flow

---

## ⚠️ Challenges Faced

* Firebase setup and configuration
* Handling mobile_scanner API changes
* Managing async data with FutureBuilder

---

## 🚀 Improvements

* Better UI/UX
* Add authentication
* Store order history
* Improve barcode accuracy

---

## 📹 Demo
](https://drive.google.com/drive/folders/1hPxaSdMdPc8oqbFCLpY298nnivHGsyMl)
