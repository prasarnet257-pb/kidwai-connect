import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/rwa_executive_model.dart';
import '../models/resident_model.dart';
import '../models/shop_model.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';
import '../models/service_provider_model.dart';
import '../models/notice_model.dart';
import '../models/complaint_model.dart';
import '../models/emergency_contact_model.dart';
import '../models/event_model.dart';
import '../models/document_model.dart';
import 'mock_data_initializer.dart';

class FirestoreService extends ChangeNotifier {
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  // Local state caches
  List<RwaExecutiveModel> _executiveMembers = [];
  List<ResidentModel> _residents = [];
  List<ShopModel> _shops = [];
  List<ProductModel> _products = [];
  final List<OrderModel> _orders = [];
  List<ServiceProviderModel> _serviceProviders = [];
  List<NoticeModel> _notices = [];
  final List<ComplaintModel> _complaints = [];
  List<EmergencyContactModel> _emergencyContacts = [];
  List<EventModel> _events = [];
  List<DocumentModel> _documents = [];

  List<RwaExecutiveModel> get executiveMembers => _executiveMembers;
  List<ResidentModel> get residents => _residents;
  List<ShopModel> get shops => _shops;
  List<ProductModel> get products => _products;
  List<OrderModel> get orders => _orders;
  List<ServiceProviderModel> get serviceProviders => _serviceProviders;
  List<NoticeModel> get notices => _notices;
  List<ComplaintModel> get complaints => _complaints;
  List<EmergencyContactModel> get emergencyContacts => _emergencyContacts;
  List<EventModel> get events => _events;
  List<DocumentModel> get documents => _documents;

  FirestoreService() {
    _loadInitialMockData();
  }

  void _loadInitialMockData() {
    _executiveMembers = MockDataInitializer.getMockExecutiveCommittee();
    _residents = MockDataInitializer.getMockResidents();
    _shops = MockDataInitializer.getMockShops();
    _products = MockDataInitializer.getMockProducts();
    _serviceProviders = MockDataInitializer.getMockServiceProviders();
    _notices = MockDataInitializer.getMockNotices();
    _emergencyContacts = MockDataInitializer.getMockEmergencyContacts();
    _events = MockDataInitializer.getMockEvents();
    _documents = MockDataInitializer.getMockDocuments();
    notifyListeners();
  }

  // --- Executive Committee ---
  void addExecutiveMember(RwaExecutiveModel member) {
    _executiveMembers.add(member);
    notifyListeners();
    try {
      _db.collection('rwa_executive').doc(member.id).set(member.toMap());
    } catch (_) {}
  }

  void updateExecutiveMember(RwaExecutiveModel member) {
    int idx = _executiveMembers.indexWhere((m) => m.id == member.id);
    if (idx != -1) {
      _executiveMembers[idx] = member;
      notifyListeners();
    }
    try {
      _db.collection('rwa_executive').doc(member.id).update(member.toMap());
    } catch (_) {}
  }

  void deleteExecutiveMember(String id) {
    _executiveMembers.removeWhere((m) => m.id == id);
    notifyListeners();
    try {
      _db.collection('rwa_executive').doc(id).delete();
    } catch (_) {}
  }

  // --- Residents ---
  void addResident(ResidentModel resident) {
    _residents.add(resident);
    notifyListeners();
    try {
      _db.collection('residents').doc(resident.id).set(resident.toMap());
    } catch (_) {}
  }

  void updateResident(ResidentModel resident) {
    int idx = _residents.indexWhere((r) => r.id == resident.id);
    if (idx != -1) {
      _residents[idx] = resident;
      notifyListeners();
    }
    try {
      _db.collection('residents').doc(resident.id).update(resident.toMap());
    } catch (_) {}
  }

  // --- Shops & Marketplace ---
  void addShop(ShopModel shop) {
    _shops.add(shop);
    notifyListeners();
    try {
      _db.collection('shops').doc(shop.id).set(shop.toMap());
    } catch (_) {}
  }

  void updateShop(ShopModel shop) {
    int idx = _shops.indexWhere((s) => s.id == shop.id);
    if (idx != -1) {
      _shops[idx] = shop;
      notifyListeners();
    }
    try {
      _db.collection('shops').doc(shop.id).update(shop.toMap());
    } catch (_) {}
  }

  // --- Products ---
  void addProduct(ProductModel product) {
    _products.add(product);
    notifyListeners();
    try {
      _db.collection('products').doc(product.id).set(product.toMap());
    } catch (_) {}
  }

  void updateProduct(ProductModel product) {
    int idx = _products.indexWhere((p) => p.id == product.id);
    if (idx != -1) {
      _products[idx] = product;
      notifyListeners();
    }
    try {
      _db.collection('products').doc(product.id).update(product.toMap());
    } catch (_) {}
  }

  // --- Orders ---
  void submitOrder(OrderModel order) {
    _orders.insert(0, order);
    notifyListeners();
    try {
      _db.collection('orders').doc(order.id).set(order.toMap());
    } catch (_) {}
  }

  void updateOrderStatus(String orderId, String newStatus) {
    int idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx != -1) {
      final old = _orders[idx];
      _orders[idx] = OrderModel(
        id: old.id,
        residentUid: old.residentUid,
        residentName: old.residentName,
        residentPhone: old.residentPhone,
        towerNumber: old.towerNumber,
        flatNumber: old.flatNumber,
        shopId: old.shopId,
        shopName: old.shopName,
        items: old.items,
        totalAmount: old.totalAmount,
        deliveryInstructions: old.deliveryInstructions,
        orderStatus: newStatus,
        orderDate: old.orderDate,
      );
      notifyListeners();
    }
    try {
      _db.collection('orders').doc(orderId).update({'orderStatus': newStatus});
    } catch (_) {}
  }

  // --- Domestic Help & Services ---
  void addServiceProvider(ServiceProviderModel provider) {
    _serviceProviders.add(provider);
    notifyListeners();
    try {
      _db.collection('service_providers').doc(provider.id).set(provider.toMap());
    } catch (_) {}
  }

  void updateServiceProvider(ServiceProviderModel provider) {
    int idx = _serviceProviders.indexWhere((sp) => sp.id == provider.id);
    if (idx != -1) {
      _serviceProviders[idx] = provider;
      notifyListeners();
    }
    try {
      _db.collection('service_providers').doc(provider.id).update(provider.toMap());
    } catch (_) {}
  }

  // --- Notices ---
  void addNotice(NoticeModel notice) {
    _notices.insert(0, notice);
    notifyListeners();
    try {
      _db.collection('notices').doc(notice.id).set(notice.toMap());
    } catch (_) {}
  }

  // --- Complaints ---
  void submitComplaint(ComplaintModel complaint) {
    _complaints.insert(0, complaint);
    notifyListeners();
    try {
      _db.collection('complaints').doc(complaint.id).set(complaint.toMap());
    } catch (_) {}
  }

  void updateComplaintStatus(String complaintId, String newStatus, String staff, String remarks) {
    int idx = _complaints.indexWhere((c) => c.id == complaintId);
    if (idx != -1) {
      final old = _complaints[idx];
      _complaints[idx] = ComplaintModel(
        id: old.id,
        residentUid: old.residentUid,
        residentName: old.residentName,
        residentPhone: old.residentPhone,
        towerNumber: old.towerNumber,
        flatNumber: old.flatNumber,
        category: old.category,
        title: old.title,
        description: old.description,
        photoUrl: old.photoUrl,
        complaintDate: old.complaintDate,
        status: newStatus,
        assignedStaffName: staff.isNotEmpty ? staff : old.assignedStaffName,
        adminRemarks: remarks.isNotEmpty ? remarks : old.adminRemarks,
      );
      notifyListeners();
    }
    try {
      _db.collection('complaints').doc(complaintId).update({
        'status': newStatus,
        'assignedStaffName': staff,
        'adminRemarks': remarks,
      });
    } catch (_) {}
  }

  // --- Emergency Contacts ---
  void addEmergencyContact(EmergencyContactModel contact) {
    _emergencyContacts.add(contact);
    notifyListeners();
    try {
      _db.collection('emergency_contacts').doc(contact.id).set(contact.toMap());
    } catch (_) {}
  }
}
