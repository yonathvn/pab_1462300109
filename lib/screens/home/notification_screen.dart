import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = [
    _NotifItem(
      icon: Icons.rocket_launch,
      title: 'Peluncuran Roket SpaceX',
      body: 'Falcon 9 berhasil membawa 60 satelit Starlink ke orbit.',
      time: '2 jam lalu',
    ),
    _NotifItem(
      icon: Icons.science,
      title: 'Penemuan Baru NASA',
      body: 'NASA mengumumkan penemuan senyawa organik di Mars.',
      time: '5 jam lalu',
    ),
    _NotifItem(
      icon: Icons.public,
      title: 'ISS Update',
      body: 'Astronot ISS berhasil menyelesaikan spacewalk selama 7 jam.',
      time: '1 hari lalu',
    ),
    _NotifItem(
      icon: Icons.star,
      title: 'Teleskop James Webb',
      body: 'Gambar terbaru galaksi jauh dirilis oleh tim James Webb.',
      time: '2 hari lalu',
    ),
    _NotifItem(
      icon: Icons.explore,
      title: 'Misi Artemis',
      body: 'NASA konfirmasi jadwal misi Artemis II berawak ke Bulan.',
      time: '3 hari lalu',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _notifications.length,
        separatorBuilder: (_, __) =>
            const Divider(color: Colors.white10, height: 1),
        itemBuilder: (_, i) {
          final n = _notifications[i];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF1E88E5).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(n.icon, color: const Color(0xFF1E88E5)),
            ),
            title: Text(
              n.title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(n.body,
                    style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                        height: 1.4)),
                const SizedBox(height: 4),
                Text(n.time,
                    style: const TextStyle(
                        color: Colors.white38, fontSize: 11)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NotifItem {
  final IconData icon;
  final String title;
  final String body;
  final String time;
  const _NotifItem({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
  });
}