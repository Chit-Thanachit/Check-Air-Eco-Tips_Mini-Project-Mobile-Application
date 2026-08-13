# Check-Air & Eco-Tips 

**Mini Project**
**Air Quality and Pollution Monitoring Application in Thailand**

Check-Air & Eco-Tips is a Flutter application developed to help users monitor real-time air quality index (AQI), particulate matter (PM2.5 and PM10), and weather conditions (temperature and humidity). The app covers all 77 provinces across Thailand by fetching accurate data from an external RESTful API. Additionally, it provides "Eco-Tips"—practical health guidelines and actionable advice to help users protect their health and reduce pollution based on current air quality situations.

---

## 📸 Screenshots

<div align="center">
  <img src="https://github.com/user-attachments/assets/c381684e-fcc2-415e-b71c-613a38f17ae8" width="250" />
  <img src="https://github.com/user-attachments/assets/2b8ef503-75a5-401a-ba4b-7fe7231b0137" width="250" />
  <img src="https://github.com/user-attachments/assets/41c17674-1ddb-4749-8bde-46270e9f6595" width="250" />
</div>

---

## Features

* **Real-time Monitoring:** Track real-time AQI, PM2.5, PM10, and current weather conditions.
* **77 Provinces Coverage:** Supports accurate data retrieval for all 77 provinces in Thailand.
* **Dynamic Color Indicators:** The AQI values and background colors dynamically adapt based on air pollution severity (US AQI Standard).
* **Smart Eco-Tips:** Displays situation-based health recommendations (e.g., wearing a mask, avoiding outdoor activities) that change according to the current AQI level.
* **Auto-Refresh & Pull-to-Refresh:** Automatically fetches updated API data every hour and supports pull-to-refresh for manual data syncing.
* **Form Validation:** Includes a secure login screen with input validation and password masking.

---

## Tech Stack & Libraries

* **Framework:** Flutter (Dart)
* **State Management:** `StatefulWidget` & `setState`
* **API Integration:** `http` package for handling RESTful API requests
* **Data Parsing:** `dart:convert` for JSON data processing
* **Asynchronous Programming:** `Future`, `async/await`, and `Timer`

---

## API Reference

This project utilizes open-source data from **Open-Meteo**:
* [Open-Meteo Air Quality API](https://open-meteo.com/en/docs/air-quality-api) (for AQI, PM2.5, PM10, CO, NO2, SO2, and O3 data)
* [Open-Meteo Weather API](https://open-meteo.com/en/docs) (for temperature, humidity, and wind speed data)

---

## Developer

**Thanachit Kanya**
* Information Technology / Computer Science Student
* GitHub: [@Chit-Thanachit](https://github.com/Chit-Thanachit)
