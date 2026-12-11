import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

class TicketCategory {
  const TicketCategory(this.key, this.labelAr);

  final String key;
  final String labelAr;
}

class ThreadEntry {
  const ThreadEntry({
    required this.text,
    required this.fromMe,
    required this.at,
    this.isOpening = false,
  });

  final String text;
  final bool fromMe;
  final DateTime at;

  final bool isOpening;
}

class SupportPolicy {
  const SupportPolicy._();

  static const List<TicketCategory> categories = [
    TicketCategory('trip', 'مشكلة في رحلة'),
    TicketCategory('payment', 'المحفظة والدفع'),
    TicketCategory('account', 'الحساب والمستندات'),
    TicketCategory('app', 'مشكلة في التطبيق'),
    TicketCategory('other', 'أخرى'),
  ];

  static const int minSubject = 3;
  static const int maxSubject = 150;
  static const int minDescription = 5;
  static const int maxDescription = 2000;
  static const int minReply = 2;
  static const int maxReply = 2000;

  static String categoryLabel(String key) {
    for (final category in categories) {
      if (category.key == key) return category.labelAr;
    }
    return key;
  }

  static Map<String, String> validateTicket({
    required String? category,
    required String subject,
    required String description,
  }) {
    final errors = <String, String>{};
    if (category == null || category.isEmpty) {
      errors['category'] = 'اختر نوع المشكلة';
    }
    final trimmedSubject = subject.trim();
    if (trimmedSubject.isEmpty) {
      errors['subject'] = 'اكتب موضوع المشكلة';
    } else if (trimmedSubject.length < minSubject) {
      errors['subject'] = 'الموضوع $minSubject أحرف على الأقلّ';
    } else if (trimmedSubject.length > maxSubject) {
      errors['subject'] = 'الطول الأقصى $maxSubject حرفاً';
    }
    final trimmedDescription = description.trim();
    if (trimmedDescription.isEmpty) {
      errors['description'] = 'اكتب وصف المشكلة';
    } else if (trimmedDescription.length < minDescription) {
      errors['description'] = 'الوصف $minDescription أحرف على الأقلّ';
    } else if (trimmedDescription.length > maxDescription) {
      errors['description'] = 'الطول الأقصى $maxDescription حرفاً';
    }
    return errors;
  }

  static String? validateReply(String message) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) return 'اكتب ردّاً';
    if (trimmed.length < minReply) return 'الردّ $minReply حرفان على الأقلّ';
    if (trimmed.length > maxReply) return 'الطول الأقصى $maxReply حرفاً';
    return null;
  }

  static List<ThreadEntry> thread(SupportTicket ticket) {
    final entries = <ThreadEntry>[];
    final description = ticket.description?.trim();
    if (description != null && description.isNotEmpty) {
      entries.add(ThreadEntry(
        text: description,
        fromMe: true,
        at: ticket.createdAt,
        isOpening: true,
      ),);
    }
    final replies = [...ticket.replies]..sort((a, b) => a.id.compareTo(b.id));
    for (final reply in replies) {
      entries.add(ThreadEntry(
        text: reply.message,
        fromMe: reply.senderType == 'captain',
        at: reply.createdAt,
      ),);
    }
    final adminResponse = ticket.adminResponse?.trim();
    final duplicated = replies.any(
      (reply) => reply.isFromAdmin && reply.message.trim() == adminResponse,
    );
    if (!duplicated && adminResponse != null && adminResponse.isNotEmpty) {
      entries.add(ThreadEntry(
        text: adminResponse,
        fromMe: false,
        at: replies.isEmpty ? ticket.createdAt : replies.last.createdAt,
      ),);
    }
    return entries;
  }

  static Color statusColor(TicketStatus status, GarajiPalette palette) =>
      StatusLabels.ticketColor(status, palette);

  static const String closedMessageAr =
      'التذكرة مغلقة — افتح تذكرةً جديدة إن بقيت المشكلة';

  static bool hasRealDate(DateTime at) => at.year > 2000;
}
