import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/features/ai/presentation/pages/ai_chat_page.dart';

void main() {
  testWidgets('AiChatPage menampilkan empty state saat belum ada pesan', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: AiChatPage()),
      ),
    );
    expect(find.text('Tanyakan apa saja tentang kampus...'), findsOneWidget);
  });
}
