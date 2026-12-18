# CLOUD FIRESTORE DATABASE STRUCTURE & SCHEMAS
**RWA TYPE 5 EAST KIDWAI NAGAR - DIGITAL COMMUNITY APPLICATION**

This document describes the Cloud Firestore collections, document structures, subcollections, and indexing rules for **Kidwai Connect**.

---

## 1. COLLECTIONS OVERVIEW

| Collection Name | Description | Access Permission |
| :--- | :--- | :--- |
| `users` | Resident profiles, mobile auth, role assignments | Auth User / Admin |
| `rwa_executive` | RWA executive committee members & office bearers | Public Read / Admin Write |
| `residents` | Tower-wise residents directory | Verified Resident Read Only |
| `shops` | Society commercial shops & local marketplace vendors | Public Read / Admin & Owner Write |
| `products` | Shop product catalog, fruits, vegetables, daily essentials | Public Read / Shopkeeper Write |
| `orders` | Customer grocery & vegetable orders placed with shops | Resident & Shopkeeper Read/Write |
| `service_providers` | Plumbers, electricians, technicians | Verified Resident Read / Admin Write |
| `domestic_help` | House maids, cooks, drivers, babysitters | Verified Resident Read / Admin Write |
| `notices` | Official RWA announcements, water/power circulars | Public Read / Admin Write |
| `complaints` | Resident maintenance & security complaints | Resident Read/Write / Admin Write |
| `emergency_contacts` | 24/7 Police, Fire, Hospital & Security helplines | Public Read / Admin Write |
| `events` | Cultural gala, AGM, health checkup camps | Public Read / Admin Write |
| `documents` | Downloadable RWA Bye-laws, circulars (PDF links) | Public Read / Admin Write |
| `admin_logs` | Immutable security audit logs of administrative actions | Admin Only |

---

## 2. DOCUMENT SCHEMAS

### 2.1 `users/{userId}`
```json
{
  "uid": "USER_FIREBASE_UID_12345",
  "fullName": "Sanjeev Malhotra",
  "phoneNumber": "+919810111111",
  "towerNumber": "Tower T1",
  "flatNumber": "T1-101",
  "email": "sanjeev.malhotra@gov.in",
  "residentCategory": "Owner",
  "role": "Verified Resident",
  "isVerified": true,
  "photoUrl": "https://storage.googleapis.com/...",
  "createdAt": "2026-12-18T00:00:00.000Z",
  "consentShareContact": false
}
```

### 2.2 `rwa_executive/{id}`
```json
{
  "name": "Shri Rajesh Kumar Sharma",
  "designation": "President",
  "towerOrArea": "Tower T4 - 601",
  "publicPhoneNumber": "+91 98100 12345",
  "email": "president.rwa@kidwainagar.gov.in",
  "photoUrl": "https://...",
  "isAuthorizedToDisplayContact": true,
  "displayOrder": 1
}
```

### 2.3 `shops/{shopId}`
```json
{
  "name": "Kidwai Fresh Vegetables & Fruits",
  "category": "Vegetable Vendors",
  "shopkeeperName": "Ram Sharan Yadav",
  "locationOrTower": "Commercial Complex Shop #4",
  "phoneNumber": "+919873112345",
  "whatsAppNumber": "+919873112345",
  "photoUrl": "https://...",
  "openingHours": "07:00 AM - 09:30 PM",
  "isDeliveryAvailable": true,
  "description": "Fresh organic farm vegetables and seasonal fruits delivered to your flat.",
  "ownerUid": "SHOPKEEPER_USER_UID_99"
}
```

### 2.4 `orders/{orderId}`
```json
{
  "residentUid": "user_101",
  "residentName": "Sanjeev Malhotra",
  "residentPhone": "+919810111111",
  "towerNumber": "Tower T1",
  "flatNumber": "T1-101",
  "shopId": "shop_1",
  "shopName": "Kidwai Fresh Vegetables & Fruits",
  "items": [
    {
      "productId": "p_1",
      "productName": "Fresh Organic Tomatoes",
      "price": 40.0,
      "quantity": 2,
      "unit": "per kg"
    }
  ],
  "totalAmount": 80.0,
  "deliveryInstructions": "Leave with gate security if flat locked.",
  "orderStatus": "New Order",
  "orderDate": "2026-12-18 10:30:00"
}
```

### 2.5 `complaints/{complaintId}`
```json
{
  "residentUid": "user_101",
  "residentName": "Sanjeev Malhotra",
  "residentPhone": "+919810111111",
  "towerNumber": "Tower T1",
  "flatNumber": "T1-101",
  "category": "Lifts",
  "title": "Lift #1 abnormal vibration in T1",
  "description": "Lift jerks when stopping at 6th floor.",
  "photoUrl": "https://...",
  "complaintDate": "2026-12-18",
  "status": "Submitted",
  "assignedStaffName": "Unassigned",
  "adminRemarks": ""
}
```
