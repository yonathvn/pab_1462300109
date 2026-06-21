import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spacenews_core/providers/article_provider.dart';
import 'package:spacenews_core/widgets/headline_banner.dart';
import 'package:spacenews_core/widgets/news_card.dart';
import 'package:spacenews_core/screens/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ArticleProvider>();
      if (provider.articles.isEmpty) provider.loadArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SpaceNews Core',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<ArticleProvider>().loadArticles(),
          ),
        ],
      ),
      body: Consumer<ArticleProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) {
            return const Center(
                child: CircularProgressIndicator(
                    color: Color(0xFF1E88E5)));
          }
          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off,
                      color: Colors.white38, size: 60),
                  const SizedBox(height: 16),
                  Text(provider.error!,
                      style: const TextStyle(color: Colors.white54)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: provider.loadArticles,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }
          if (provider.articles.isEmpty) {
            return const Center(
                child: Text('Tidak ada artikel',
                    style: TextStyle(color: Colors.white54)));
          }
          return RefreshIndicator(
            onRefresh: provider.loadArticles,
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    'Headline News',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                HeadlineBanner(articles: provider.articles),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Text(
                    'Berita Terkini',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ...provider.articles.skip(5).map(
                      (a) => NewsCard(
                        article: a,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => DetailScreen(article: a)),
                        ),
                      ),
                    ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}