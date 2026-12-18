import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Kidwai Connect';
  static const String societyFullName = 'RWA TYPE 5 EAST KIDWAI NAGAR';
  static const String societySubTitle = 'Central Government General Pool Flats';
  static const String societyLocation = 'East Kidwai Nagar, New Delhi - 110023';

  // Primary Theme Colors (Green, White, Subtle Red Accent)
  static const Color primaryGreen = Color(0xFF1B5E20); // Dark Forest Green
  static const Color secondaryGreen = Color(0xFF2E7D32); // Medium Green
  static const Color accentGreen = Color(0xFF4CAF50); // Bright Green
  static const Color lightGreenBg = Color(0xFFE8F5E9); // Light Tint
  static const Color accentRed = Color(0xFFD32F2F); // Emergency / Warning Red
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF5F7F6);
  static const Color cardBorderColor = Color(0xFFE0E0E0);
  static const Color textDark = Color(0xFF212121);
  static const Color textMuted = Color(0xFF757575);

  // User Roles
  static const String roleSuperAdmin = 'Super Administrator';
  static const String rolePresident = 'RWA President';
  static const String roleSecretary = 'RWA Secretary';
  static const String roleExecMember = 'RWA Executive Member';
  static const String roleTowerCoord = 'Tower Coordinator';
  static const String roleVerifiedResident = 'Verified Resident';
  static const String roleGuest = 'Public Guest';
  static const String roleShopkeeper = 'Shopkeeper';

  // Resident Categories
  static const List<String> residentCategories = [
    'Owner',
    'Tenant',
    'Family Member',
  ];

  // Towers in East Kidwai Nagar Type 5
  static const List<String> towers = [
    'Tower T1',
    'Tower T2',
    'Tower T3',
    'Tower T4',
    'Tower T5',
    'Tower T6',
    'Tower T7',
    'Tower T8',
    'Tower T9',
    'Tower T10',
  ];

  // Domestic & Service Help Categories
  static const List<String> serviceCategories = [
    'House Maids',
    'Cooks',
    'Drivers',
    'Babysitters',
    'Caretakers',
    'Plumbers',
    'Electricians',
    'Carpenters',
    'Painters',
    'AC Repair Technicians',
    'Washing Machine Repair',
    'Refrigerator Repair',
    'RO Water Purifier Repair',
    'Pest Control',
    'Other Maintenance Services',
  ];

  // Shop Categories
  static const List<String> shopCategories = [
    'Grocery Stores',
    'Fruit Shops',
    'Vegetable Vendors',
    'Milk and Dairy',
    'Medical Stores',
    'General Stores',
    'Stationery',
    'Bakery and Sweets',
    'Restaurants and Food Delivery',
    'Electrical Shops',
    'Hardware Shops',
    'Tailoring',
    'Laundry and Dry Cleaning',
    'Other Services',
  ];

  // Complaint Categories
  static const List<String> complaintCategories = [
    'Security',
    'Lifts',
    'Water Supply',
    'Electricity',
    'Sanitation',
    'Civil Maintenance',
    'Parking',
    'Horticulture',
    'Other Issues',
  ];

  // Disclaimer text
  static const String serviceDisclaimer =
      'Disclaimer: RWA registration or listing is for community convenience only. '
      'It does not constitute a legal guarantee of background clearance, integrity, or service quality.';

  static const String consentNotice =
      'Privacy Policy: Personal phone numbers and emails are hidden by default to safeguard resident privacy. '
      'Direct contact options require resident consent.';
}
