import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationService {
  // East Kidwai Nagar Type 5 Coordinates (New Delhi)
  static const LatLng kidwaiNagarCoordinates = LatLng(28.5724, 77.2140);

  static Future<void> makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    final Uri url = Uri.parse('tel:$cleanPhone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      debugPrint('Could not launch phone call to $phoneNumber');
    }
  }

  static Future<void> launchWhatsApp({
    required String phoneNumber,
    required String message,
  }) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    final encodedMsg = Uri.encodeComponent(message);
    final Uri url = Uri.parse('https://wa.me/$cleanPhone?text=$encodedMsg');
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch WhatsApp for $phoneNumber');
    }
  }

  static Future<void> openGoogleMapsLocation() async {
    final Uri url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${kidwaiNagarCoordinates.latitude},${kidwaiNagarCoordinates.longitude}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
