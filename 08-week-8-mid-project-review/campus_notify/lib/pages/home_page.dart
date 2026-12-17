import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../messaging/push_service.dart';
import '../routes.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String _tokenSnippet = 'Memuat token...';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _setupFcm());
  }

  Future<void> _setupFcm() async {
    try {
      final granted = await requestNotificationPermission();
      if (!granted) debugPrint('Notifikasi ditolak user');

      await initFcmToken(
        onToken: (token) async {
          if (mounted) {
            setState(() {
              _tokenSnippet = token.length > 12
                  ? '${token.substring(0, 12)}...'
                  : token;
            });
          }
        },
      );
    } catch (e) {
      debugPrint('FCM setup error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authStateProvider.notifier).logout();
              if (context.mounted) context.go(Routes.login);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Selamat datang di Campus Notify!'),
            const SizedBox(height: 20),
            const Text(
              'FCM Token (12 karakter pertama):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              _tokenSnippet,
              style: const TextStyle(color: Colors.blue, fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go(Routes.announcementById('123')),
              child: const Text('Lihat Pengumuman'),
            ),
          ],
        ),
      ),
    );
  }
}
