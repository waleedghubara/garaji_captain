import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../profile/profile_screen.dart';

final contentPageProvider = FutureProvider.family<ContentPage, String>(
  (ref, slug) async {
    ref.keepAlive();
    return ref.read(contentApiProvider).page(slug);
  },
);

class LegalScreen extends ConsumerWidget {
  const LegalScreen({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(contentPageProvider(slug));
    final serverTitle = page.value?.title.trim() ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(serverTitle.isEmpty ? LegalSlugs.titleFor(slug) : serverTitle),
      ),
      body: page.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(contentPageProvider(slug)),
        ),
        data: (value) {
          final text = HtmlText.toPlain(value.contentHtml);
          if (text.isEmpty) {
            return const EmptyState(
              title: 'لا محتوى بعد',
              icon: Icons.description_outlined,
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(GarajiSpacing.lg),
            child: SelectableText(
              text,
              style: GarajiText.body1.copyWith(height: 1.7),
            ),
          );
        },
      ),
    );
  }
}
