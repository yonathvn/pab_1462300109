import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../models/article_model.dart';
import '../../services/firestore_service.dart';
import '../detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FirestoreService();
    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: StreamBuilder<QuerySnapshot>(
        stream: service.favoritesStream(),
        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Color(0xFF1E88E5)));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.white24),
                  SizedBox(height: 16),
                  Text('Belum ada artikel favorit',
                      style: TextStyle(color: Colors.white54)),
                ],
              ),
            );
          }
          final docs = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i].data() as Map<String, dynamic>;
              final article = Article(
                id: data['id'] as int,
                title: data['title'] as String,
                url: data['url'] as String? ?? '',
                imageUrl: data['imageUrl'] as String? ?? '',
                newsSite: data['newsSite'] as String? ?? '',
                summary: data['summary'] as String? ?? '',
                publishedAt: data['publishedAt'] as String? ?? '',
              );
              return ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: article.imageUrl.isNotEmpty
                      ? Image.network(article.imageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox(
                              width: 60,
                              height: 60,
                              child: Icon(Icons.image, color: Colors.white24)))
                      : const SizedBox(
                          width: 60,
                          height: 60,
                          child: Icon(Icons.image, color: Colors.white24)),
                ),
                title: Text(
                  article.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                subtitle: Text(
                  article.newsSite,
                  style: const TextStyle(
                      color: Color(0xFF1E88E5), fontSize: 11),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => service.removeFavorite(article.id),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => DetailScreen(article: article)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}