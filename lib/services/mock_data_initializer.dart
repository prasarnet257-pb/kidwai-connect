import '../models/rwa_executive_model.dart';
import '../models/resident_model.dart';
import '../models/shop_model.dart';
import '../models/product_model.dart';
import '../models/service_provider_model.dart';
import '../models/notice_model.dart';
import '../models/emergency_contact_model.dart';
import '../models/event_model.dart';
import '../models/document_model.dart';

class MockDataInitializer {
  static List<RwaExecutiveModel> getMockExecutiveCommittee() {
    return [
      RwaExecutiveModel(
        id: 'exec_1',
        name: 'Shri Rajesh Kumar Sharma',
        designation: 'President',
        towerOrArea: 'Tower T4 - 601',
        publicPhoneNumber: '+91 98100 12345',
        email: 'president.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1005/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 1,
      ),
      RwaExecutiveModel(
        id: 'exec_2',
        name: 'Dr. Anita Verma',
        designation: 'Vice President',
        towerOrArea: 'Tower T2 - 304',
        publicPhoneNumber: '+91 98111 23456',
        email: 'vp.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1027/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 2,
      ),
      RwaExecutiveModel(
        id: 'exec_3',
        name: 'Shri Manoj Chawla',
        designation: 'General Secretary',
        towerOrArea: 'Tower T6 - 902',
        publicPhoneNumber: '+91 98710 34567',
        email: 'secretary.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1012/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 3,
      ),
      RwaExecutiveModel(
        id: 'exec_4',
        name: 'Shri Vikramaditya Singh',
        designation: 'Joint Secretary',
        towerOrArea: 'Tower T1 - 202',
        publicPhoneNumber: '+91 99102 45678',
        email: 'jointsec.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1000/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 4,
      ),
      RwaExecutiveModel(
        id: 'exec_5',
        name: 'Smt. Sunita Gupta',
        designation: 'Treasurer',
        towerOrArea: 'Tower T3 - 405',
        publicPhoneNumber: '+91 98105 56789',
        email: 'treasurer.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1062/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 5,
      ),
      RwaExecutiveModel(
        id: 'exec_6',
        name: 'Shri Alok Nath Mishra',
        designation: 'Tower Coordinator (T1-T3)',
        towerOrArea: 'Tower T3 - 101',
        publicPhoneNumber: '+91 98108 67890',
        email: 'tc1.rwa@kidwainagar.gov.in',
        photoUrl: 'https://picsum.photos/id/1025/200/200',
        isAuthorizedToDisplayContact: true,
        displayOrder: 6,
      ),
    ];
  }

  static List<ResidentModel> getMockResidents() {
    return [
      ResidentModel(
        id: 'res_101',
        name: 'Sanjeev Malhotra',
        towerNumber: 'Tower T1',
        floorNumber: 'Floor 1',
        flatNumber: 'T1-101',
        residentCategory: 'Owner',
        photoUrl: 'https://picsum.photos/id/1005/200/200',
        publicPhone: '+91 98101 11111',
        hasConsentedToContact: false,
      ),
      ResidentModel(
        id: 'res_102',
        name: 'Pooja Agarwal',
        towerNumber: 'Tower T1',
        floorNumber: 'Floor 1',
        flatNumber: 'T1-102',
        residentCategory: 'Tenant',
        photoUrl: 'https://picsum.photos/id/1027/200/200',
        publicPhone: '+91 98101 22222',
        hasConsentedToContact: true,
      ),
      ResidentModel(
        id: 'res_201',
        name: 'Ramesh Chandra Roy',
        towerNumber: 'Tower T2',
        floorNumber: 'Floor 2',
        flatNumber: 'T2-201',
        residentCategory: 'Owner',
        photoUrl: 'https://picsum.photos/id/1012/200/200',
        publicPhone: '+91 98102 33333',
        hasConsentedToContact: false,
      ),
      ResidentModel(
        id: 'res_301',
        name: 'Meenakshi Sundaram',
        towerNumber: 'Tower T3',
        floorNumber: 'Floor 3',
        flatNumber: 'T3-301',
        residentCategory: 'Family Member',
        photoUrl: 'https://picsum.photos/id/1062/200/200',
        publicPhone: '+91 98103 44444',
        hasConsentedToContact: true,
      ),
      ResidentModel(
        id: 'res_401',
        name: 'Gurpreet Singh Dhillon',
        towerNumber: 'Tower T4',
        floorNumber: 'Floor 4',
        flatNumber: 'T4-401',
        residentCategory: 'Owner',
        photoUrl: 'https://picsum.photos/id/1025/200/200',
        publicPhone: '+91 98104 55555',
        hasConsentedToContact: false,
      ),
    ];
  }

  static List<ShopModel> getMockShops() {
    return [
      ShopModel(
        id: 'shop_1',
        name: 'Kidwai Fresh Vegetables & Fruits',
        category: 'Vegetable Vendors',
        shopkeeperName: 'Ram Sharan Yadav',
        locationOrTower: 'Commercial Complex Shop #4',
        phoneNumber: '+91 98731 12345',
        whatsAppNumber: '+919873112345',
        photoUrl: 'https://picsum.photos/id/292/400/250',
        openingHours: '07:00 AM - 09:30 PM',
        isDeliveryAvailable: true,
        description: 'Fresh organic farm vegetables and seasonal fruits delivered to your flat.',
      ),
      ShopModel(
        id: 'shop_2',
        name: 'Type 5 Central Grocery Store',
        category: 'Grocery Stores',
        shopkeeperName: 'Gupta Brothers',
        locationOrTower: 'Commercial Complex Shop #1 & #2',
        phoneNumber: '+91 98109 98765',
        whatsAppNumber: '+919810998765',
        photoUrl: 'https://picsum.photos/id/1080/400/250',
        openingHours: '08:00 AM - 10:00 PM',
        isDeliveryAvailable: true,
        description: 'All household groceries, pulses, spices, oils, and daily essentials.',
      ),
      ShopModel(
        id: 'shop_3',
        name: 'Apollo Pharmacy & Medicals',
        category: 'Medical Stores',
        shopkeeperName: 'Dr. K. L. Mehta',
        locationOrTower: 'Adjacent to Tower T5 Gate',
        phoneNumber: '+91 98112 54321',
        whatsAppNumber: '+919811254321',
        photoUrl: 'https://picsum.photos/id/429/400/250',
        openingHours: '08:00 AM - 11:00 PM (24/7 Emergency Delivery)',
        isDeliveryAvailable: true,
        description: 'Medicines, surgical equipment, baby products and health supplements.',
      ),
      ShopModel(
        id: 'shop_4',
        name: 'Mother Dairy Booth East Kidwai Nagar',
        category: 'Milk and Dairy',
        shopkeeperName: 'Subhash Chandra',
        locationOrTower: 'Near Central Park Gate 2',
        phoneNumber: '+91 99990 12345',
        whatsAppNumber: '+919999012345',
        photoUrl: 'https://picsum.photos/id/225/400/250',
        openingHours: '06:00 AM - 02:00 PM, 04:00 PM - 09:00 PM',
        isDeliveryAvailable: true,
        description: 'Fresh milk, curd, paneer, butter, ice cream, and bakery items.',
      ),
    ];
  }

  static List<ProductModel> getMockProducts() {
    final String now = DateTime.now().toString().split(' ')[0];
    return [
      ProductModel(
        id: 'p_1',
        shopId: 'shop_1',
        name: 'Fresh Organic Tomatoes',
        category: 'Vegetables',
        price: 40.0,
        unit: 'per kg',
        imageUrl: 'https://picsum.photos/id/1080/200/200',
        isAvailable: true,
        lastUpdated: now,
      ),
      ProductModel(
        id: 'p_2',
        shopId: 'shop_1',
        name: 'Shimla Apples (Grade A)',
        category: 'Fruits',
        price: 160.0,
        unit: 'per kg',
        imageUrl: 'https://picsum.photos/id/102/200/200',
        isAvailable: true,
        lastUpdated: now,
      ),
      ProductModel(
        id: 'p_3',
        shopId: 'shop_1',
        name: 'Spinach / Palak',
        category: 'Vegetables',
        price: 30.0,
        unit: 'per bunch',
        imageUrl: 'https://picsum.photos/id/292/200/200',
        isAvailable: true,
        lastUpdated: now,
      ),
      ProductModel(
        id: 'p_4',
        shopId: 'shop_2',
        name: 'Fortune Basmati Rice (5kg)',
        category: 'Grocery',
        price: 450.0,
        unit: 'per pack',
        imageUrl: 'https://picsum.photos/id/1060/200/200',
        isAvailable: true,
        lastUpdated: now,
      ),
      ProductModel(
        id: 'p_5',
        shopId: 'shop_2',
        name: 'Aashirvaad Whole Wheat Atta (10kg)',
        category: 'Grocery',
        price: 380.0,
        unit: 'per pack',
        imageUrl: 'https://picsum.photos/id/1060/200/200',
        isAvailable: true,
        lastUpdated: now,
      ),
    ];
  }

  static List<ServiceProviderModel> getMockServiceProviders() {
    return [
      ServiceProviderModel(
        id: 'sp_1',
        name: 'Kamla Devi',
        category: 'House Maids',
        phoneNumber: '+91 98765 43210',
        photoUrl: 'https://picsum.photos/id/1027/200/200',
        availability: 'Morning 07:00 AM - 12:00 PM',
        towersServed: ['Tower T1', 'Tower T2', 'Tower T3'],
        experienceYears: '6 Years in Type 5',
        description: 'Dusting, sweeping, mopping, utensil cleaning. Punctual & trustworthy.',
        isRwaVerified: true,
        verificationBadgeDate: '2026-01-15',
      ),
      ServiceProviderModel(
        id: 'sp_2',
        name: 'Shyam Sundar Singh',
        category: 'Plumbers',
        phoneNumber: '+91 98112 99887',
        photoUrl: 'https://picsum.photos/id/1005/200/200',
        availability: '24/7 On-Call',
        towersServed: ['Tower T1', 'Tower T2', 'Tower T3', 'Tower T4', 'Tower T5', 'Tower T6', 'Tower T7', 'Tower T8', 'Tower T9', 'Tower T10'],
        experienceYears: '10 Years',
        description: 'Pipe leakage, tap fitting, flush tank repair, sanitary fixture installation.',
        isRwaVerified: true,
        verificationBadgeDate: '2026-02-01',
      ),
      ServiceProviderModel(
        id: 'sp_3',
        name: 'Rajesh Electricians',
        category: 'Electricians',
        phoneNumber: '+91 98711 22334',
        photoUrl: 'https://picsum.photos/id/1012/200/200',
        availability: '08:00 AM - 08:00 PM',
        towersServed: ['Tower T1', 'Tower T2', 'Tower T3', 'Tower T4', 'Tower T5'],
        experienceYears: '8 Years',
        description: 'Short circuit troubleshooting, fan installation, MCB & switch board repairs.',
        isRwaVerified: true,
        verificationBadgeDate: '2026-01-10',
      ),
      ServiceProviderModel(
        id: 'sp_4',
        name: 'Sunita Sharma',
        category: 'Cooks',
        phoneNumber: '+91 99100 88776',
        photoUrl: 'https://picsum.photos/id/1062/200/200',
        availability: '07:00 AM - 02:00 PM & 06:00 PM - 09:00 PM',
        towersServed: ['Tower T4', 'Tower T5', 'Tower T6'],
        experienceYears: '5 Years',
        description: 'Expert in North Indian, South Indian, and Jain vegetarian cooking.',
        isRwaVerified: true,
        verificationBadgeDate: '2026-02-10',
      ),
    ];
  }

  static List<NoticeModel> getMockNotices() {
    return [
      NoticeModel(
        id: 'notice_1',
        title: 'Scheduled Water Supply Interruption in Towers T1 - T5',
        description:
            'Please be informed that underground water tank cleaning and maintenance is scheduled on Saturday, 20th Dec 2026 from 10:00 AM to 02:00 PM. Residents are requested to store adequate water.',
        category: 'Water Supply',
        datePublished: '17 Dec 2026',
        publishedBy: 'RWA Maintenance Desk',
        isImportant: true,
        isPublic: true,
      ),
      NoticeModel(
        id: 'notice_2',
        title: 'Annual General Body Meeting (AGM) Notice',
        description:
            'The Executive Committee invites all registered residents for the AGM to be held at the Community Centre Auditorium on Sunday, 28th Dec at 11:00 AM.',
        category: 'GBM',
        datePublished: '15 Dec 2026',
        publishedBy: 'RWA President & Secretary',
        isImportant: true,
        isPublic: true,
      ),
      NoticeModel(
        id: 'notice_3',
        title: 'Lift #2 Routine Servicing in Tower T6',
        description:
            'Lift #2 will remain shut for mandatory wire rope inspection from 02:00 PM to 05:00 PM today. Lift #1 will remain fully operational.',
        category: 'Lift Maintenance',
        datePublished: '16 Dec 2026',
        publishedBy: 'NBCC Lift Maintenance Team',
        isImportant: false,
        isPublic: true,
      ),
    ];
  }

  static List<EmergencyContactModel> getMockEmergencyContacts() {
    return [
      EmergencyContactModel(
        id: 'em_1',
        title: 'RWA Security Control Room (Main Gate)',
        category: 'Security Office',
        phoneNumber: '+91 11 2467 8901',
        alternateNumber: '+91 98100 00001',
        description: '24/7 Security Desk & Gate Pass verification',
        iconName: 'security',
      ),
      EmergencyContactModel(
        id: 'em_2',
        title: 'Safdarjung Hospital Emergency Desk',
        category: 'Nearest Hospital',
        phoneNumber: '+91 11 2616 5060',
        alternateNumber: '102',
        description: 'Located 1.5 km from East Kidwai Nagar',
        iconName: 'local_hospital',
      ),
      EmergencyContactModel(
        id: 'em_3',
        title: 'Kidwai Nagar Fire Station',
        category: 'Fire Services',
        phoneNumber: '101',
        alternateNumber: '+91 11 2462 3344',
        description: 'Emergency Delhi Fire Service response',
        iconName: 'local_fire_department',
      ),
      EmergencyContactModel(
        id: 'em_4',
        title: 'Delhi Police Control Room (Kotla Station)',
        category: 'Police',
        phoneNumber: '112',
        alternateNumber: '+91 11 2461 7137',
        description: 'Nearest Police Helpline & PCR Response',
        iconName: 'local_police',
      ),
      EmergencyContactModel(
        id: 'em_5',
        title: 'Lift Emergency Technician 24x7',
        category: 'Lift Emergency',
        phoneNumber: '+91 98100 88990',
        description: 'Instant response for lift entrapment or breakdown',
        iconName: 'elevator',
      ),
      EmergencyContactModel(
        id: 'em_6',
        title: 'Electricity Complaint Desk (BSES Rajdhani)',
        category: 'Electricity',
        phoneNumber: '19123',
        alternateNumber: '+91 11 3999 9707',
        description: 'Power outage & transformer failure helpline',
        iconName: 'flash_on',
      ),
    ];
  }

  static List<EventModel> getMockEvents() {
    return [
      EventModel(
        id: 'event_1',
        title: 'Kidwai Nagar New Year Gala & Cultural Night',
        description: 'Join us for music, dance performances, games for children, and community dinner at Central Park.',
        eventDate: '31 Dec 2026',
        time: '07:00 PM onwards',
        venue: 'Central Park Lawn, Type 5',
        organizer: 'RWA Cultural Committee',
        imageUrl: 'https://picsum.photos/id/1058/400/200',
      ),
      EventModel(
        id: 'event_2',
        title: 'Free Health Checkup & Dental Camp',
        description: 'Free health screening including BP, Sugar, ECG & Dental checkups sponsored by AIIMS Senior Doctors.',
        eventDate: '05 Jan 2027',
        time: '09:00 AM - 02:00 PM',
        venue: 'Community Hall Ground Floor',
        organizer: 'RWA Health Wing',
        imageUrl: 'https://picsum.photos/id/429/400/200',
      ),
    ];
  }

  static List<DocumentModel> getMockDocuments() {
    return [
      DocumentModel(
        id: 'doc_1',
        title: 'RWA Type 5 East Kidwai Nagar Constitution & Bye-Laws',
        category: 'RWA Bye-Laws',
        fileUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        uploadDate: '01 Jan 2026',
        fileSize: '2.4 MB',
      ),
      DocumentModel(
        id: 'doc_2',
        title: 'NBCC Maintenance & Parking Allocations Circular 2026',
        category: 'Circulars',
        fileUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        uploadDate: '10 Nov 2026',
        fileSize: '1.8 MB',
      ),
      DocumentModel(
        id: 'doc_3',
        title: 'Domestic Help Registration & Security Verification Guidelines',
        category: 'Society Guidelines',
        fileUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        uploadDate: '15 Aug 2026',
        fileSize: '950 KB',
      ),
    ];
  }
}
