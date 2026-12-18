import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocalization extends ChangeNotifier {
  static const String _langKey = 'selected_language';
  String _currentLanguage = 'en'; // 'en' or 'hi'

  String get currentLanguage => _currentLanguage;
  bool get isHindi => _currentLanguage == 'hi';

  AppLocalization() {
    _loadLanguagePreference();
  }

  Future<void> _loadLanguagePreference() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString(_langKey) ?? 'en';
    notifyListeners();
  }

  Future<void> setLanguage(String langCode) async {
    _currentLanguage = langCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, langCode);
    notifyListeners();
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'Kidwai Connect',
      'society_name': 'RWA TYPE 5 EAST KIDWAI NAGAR',
      'society_subtitle': 'Central Government General Pool Flats',
      'home': 'Home',
      'directory': 'Directory',
      'marketplace': 'Marketplace',
      'services': 'Services',
      'profile': 'Profile',
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'search_placeholder': 'Search notices, shops, residents...',
      'executive_committee': 'RWA Executive Committee',
      'residents_directory': 'Residents Directory',
      'domestic_help': 'Domestic Help & Services',
      'plumbers_electricians': 'Plumbers & Electricians',
      'marketplace_shops': 'Society Shops & Marketplace',
      'fruits_vegetables': 'Fruits & Vegetables',
      'grocery_daily': 'Grocery & Daily Needs',
      'medical_stores': 'Medical Stores',
      'notices': 'Notices & Announcements',
      'complaints': 'Complaints & Suggestions',
      'emergency_contacts': 'Emergency Contacts',
      'events': 'Events & Activities',
      'documents': 'Important Documents',
      'contact_rwa': 'Contact RWA',
      'admin_panel': 'Admin Dashboard',
      'verification_pending': 'Verification Pending',
      'disclaimer': 'Disclaimer',
      'order_now': 'Order Now',
      'call_now': 'Call Now',
      'whatsapp': 'WhatsApp',
      'switch_language': 'हिंदी में बदलें',
    },
    'hi': {
      'app_name': 'किदवई कनेक्ट',
      'society_name': 'आर.डब्ल्यू.ए. टाइप 5 ईस्ट किदवई नगर',
      'society_subtitle': 'केंद्रीय सरकार सामान्य पूल फ्लैट्स',
      'home': 'मुख्य पृष्ठ',
      'directory': 'निर्देशिका',
      'marketplace': 'मार्केटप्लेस',
      'services': 'सेवाएं',
      'profile': 'प्रोफ़ाइल',
      'login': 'लॉग इन',
      'register': 'पंजीकरण',
      'logout': 'लॉग आउट',
      'search_placeholder': 'सूचनाएं, दुकानें, निवासी खोजें...',
      'executive_committee': 'आरडब्ल्यूए कार्यकारी समिति',
      'residents_directory': 'निवासी निर्देशिका',
      'domestic_help': 'घरेलू सहायक व सेवाएं',
      'plumbers_electricians': 'प्लंबर और इलेक्ट्रीशियन',
      'marketplace_shops': 'सोसाइटी दुकानें व मार्केटप्लेस',
      'fruits_vegetables': 'फल और सब्जियां',
      'grocery_daily': 'किराना व दैनिक आवश्यकताएं',
      'medical_stores': 'मेडिकल स्टोर्स',
      'notices': 'सूचनाएं एवं घोषणाएं',
      'complaints': 'शिकायतें और सुझाव',
      'emergency_contacts': 'आपातकालीन संपर्क',
      'events': 'कार्यक्रम एवं गतिविधियां',
      'documents': 'महत्वपूर्ण दस्तावेज',
      'contact_rwa': 'आरडब्ल्यूए से संपर्क करें',
      'admin_panel': 'व्यवस्थापक डैशबोर्ड',
      'verification_pending': 'सत्यापन लंबित',
      'disclaimer': 'अस्वीकरण',
      'order_now': 'अभी ऑर्डर करें',
      'call_now': 'अभी कॉल करें',
      'whatsapp': 'व्हाट्सएप',
      'switch_language': 'Switch to English',
    },
  };

  String getText(String key) {
    return _localizedValues[_currentLanguage]?[key] ??
        _localizedValues['en']?[key] ??
        key;
  }
}
