import 'package:flutter/material.dart';

class Helpers {
  Helpers._();

  /// Format relative time (e.g. "Il y a 2h")
  static String relativeTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 60) return 'Il y a ${diff.inMinutes}min';
    if (diff.inHours < 24) return 'Il y a ${diff.inHours}h';
    if (diff.inDays == 1) return 'Hier';
    return 'Il y a ${diff.inDays}j';
  }

  /// Open WhatsApp with a phone number
  static String whatsappUrl(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');
    return 'https://wa.me/$cleaned';
  }

  /// Show a snackbar
  static void showSnack(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}
