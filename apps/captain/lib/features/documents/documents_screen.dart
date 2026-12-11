import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المستندات')),
      body: const EmptyState(
        title: 'المستندات',
        message: 'قيد الإنشاء — C05.',
        icon: Icons.folder_shared_outlined,
      ),
    );
  }
}
