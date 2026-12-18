# RWA TYPE 5 EAST KIDWAI NAGAR – DIGITAL COMMUNITY APPLICATION
**Kidwai Connect Mobile Platform (Android & iOS)**

![Flutter Version](https://img.shields.io/badge/Flutter-3.50.3-brightgreen.svg)
![Dart Version](https://img.shields.io/badge/Dart-3.14.3-blue.svg)
![Firebase](https://img.shields.io/badge/Firebase-Backend-orange.svg)

## 📌 Executive Summary
**Kidwai Connect** is a complete, production-ready cross-platform mobile application developed using Flutter, Dart, and Firebase for **RWA TYPE 5 EAST KIDWAI NAGAR** (Central Government General Pool Residential Accommodation, New Delhi, India).

The platform digitally connects residents, RWA executive committee members, local shopkeepers, domestic workers, maintenance technicians, and emergency service providers.

---

## 🎨 Color Palette & Design Architecture
- **Primary Color:** Forest Green (`#1B5E20`)
- **Secondary Color:** Medium Green (`#2E7D32`)
- **Light Tint:** Soft Mint (`#E8F5E9`)
- **Accent Color:** Emergency & Warning Red (`#D32F2F`)
- **Background:** Off-White / Clean Grey (`#F5F7F6`)

---

## 🚀 Key Modules & Architecture

### 1. 🏠 Comprehensive Dashboard (14 Grid Modules)
1. **RWA Executive Committee:** Office bearers, designations, tower responsibilities, authorized public contacts.
2. **Residents Directory:** Searchable Tower → Floor → Flat structure with strict consent-based contact privacy.
3. **Domestic Help Services:** House Maids, Cooks, Drivers, Babysitters, Caretakers with RWA verification badges.
4. **Plumbers & Electricians:** Carpenters, Painters, AC Repair, Washing Machine, Refrigerator, RO Repair, Pest Control.
5. **Society Shops & Marketplace:** Grocery, Dairy, Medical, Sweets, Tailoring, Laundry, Food Delivery.
6. **Fruits & Vegetables Vendors:** Daily updated price list, stock availability, WhatsApp ordering.
7. **Grocery & Daily Needs:** Product listing, pricing, and shopping cart.
8. **Medical Stores:** Pharmacy profiles with 24/7 emergency delivery contacts.
9. **Society Notices & Announcements:** Water, Electricity, Lift, Security, Parking, RWA Meetings, GBM circulars.
10. **Complaints & Suggestions:** Resident complaint lodging, category selection, status tracking, admin resolution.
11. **Emergency Contacts:** 1-tap call dialing for Police, Fire, Ambulance, Safdarjung Hospital, Security, Lift Emergency.
12. **Society Events & Activities:** Cultural events, health checkup camps, sports festivals.
13. **Important Documents:** Downloadable RWA Bye-laws, NBCC guidelines, circulars.
14. **Contact RWA:** Office timings, location map, official emails & support desk.

### 2. 🔐 Security & Access Control
- **Public Access without Login:** RWA info, notices, events, shops, emergency helplines, guidelines.
- **Resident Verification Required:** Residents Directory, Domestic Help Directory, Complaint Submission, Shopping Cart.
- **Role-Based Access Control (RBAC):**
  - Super Administrator
  - RWA President
  - RWA Secretary
  - RWA Executive Member
  - Tower Coordinator
  - Verified Resident
  - Shopkeeper
  - Public Guest

---

## 🛠 Project Structure

```
lib/
├── configuration/        # Theme, Constants, Localization, Firebase Options
├── models/               # Data Models (User, Notice, Shop, Order, Complaint, etc.)
├── services/             # Auth, Firestore, Storage, Notifications, Location, Mock Initializer
├── authentication/       # Mobile OTP Login, Registration, Approval Pending Screens
├── screens/              # Main Container, Dashboard, Search, Info, Events, Documents, Emergency
├── rwa_executive/        # Committee Directory & Contact Access
├── residents/            # Residents Directory & Detailed Profiles
├── marketplace/          # Marketplace, Shop Details, Cart, Orders, Vendor Rates, Shopkeeper Portal
├── domestic_services/    # Maids & Service Technicians Directory
├── notices/              # Notices & Announcements
├── complaints/           # Resident Complaint System & Resolution Tracker
├── profile/              # User Profile & Consent Settings
├── admin/                # Full RWA Executive Panel & Audit Logs
└── widgets/              # Reusable Service Cards, Status Badges, Search Bar, Disclaimer Banners
```

---

## ⚡ Setup & Execution Instructions

### Prerequisites
1. Flutter SDK v3.50+ installed.
2. Android Studio / VS Code configured with Flutter plugins.

### Building & Running the Project
```bash
# 1. Fetch dependencies
flutter pub get

# 2. Run static analyzer check
flutter analyze

# 3. Run application on connected Android/iOS device or emulator
flutter run
```

---

## 📄 Security & Database Files
- `firestore.rules`: Cloud Firestore security rules file.
- `storage.rules`: Firebase Storage security rules file.
- `ADMINISTRATOR_GUIDE.md`: Guide for RWA Executive Committee.
- `DEPLOYMENT_GUIDE.md`: Google Play Store & Apple App Store deployment guide.
- `DATABASE_STRUCTURE.md`: Firestore collections & fields schema documentation.
