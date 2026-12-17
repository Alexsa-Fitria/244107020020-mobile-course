import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../messaging/push_service.dart';
import '../routes.dart';
import '../features/announcements/domain/entities/announcement.dart';
import '../features/announcements/presentation/providers/announcement_providers.dart';
import '../features/ai/presentation/pages/ai_chat_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _setupFcm());
  }

  Future<void> _setupFcm() async {
    try {
      final granted = await requestNotificationPermission();
      if (!granted) debugPrint('Notifikasi ditolak user');
      await initFcmToken(onToken: (token) async {});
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
            icon: const Icon(Icons.chat),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AiChatPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authStateProvider.notifier).logout();
              if (context.mounted) context.go(Routes.login);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari judul pengumuman...',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) =>
                  ref.read(searchQueryProvider.notifier).setQuery(value),
            ),
          ),
          Expanded(
            child: RepaintBoundary(
              child: ref.watch(filteredAnnouncementsProvider).when(
                    data: (list) {
                      if (list.isEmpty) {
                        return const Center(
                          child: Text('Tidak ada pengumuman yang cocok'),
                        );
                      }
                      return ListView.builder(
                        itemCount: list.length,
                        itemExtent: 72,
                        itemBuilder: (context, i) {
                          final a = list[i];
                          return _AnnouncementTile(
                            announcement: a,
                            onTap: () =>
                                context.go(Routes.announcementById(a.id)),
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text('Gagal memuat: $e')),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnnouncementTile extends StatelessWidget {
  const _AnnouncementTile({required this.announcement, required this.onTap});

  final Announcement announcement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(announcement.title),
      subtitle: Text(
        announcement.body,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
    );
  }
}
