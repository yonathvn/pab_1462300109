class Article {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;

  const Article({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        id: json['id'] as int,
        title: json['title'] as String? ?? '',
        url: json['url'] as String? ?? '',
        imageUrl: json['image_url'] as String? ?? '',
        newsSite: json['news_site'] as String? ?? '',
        summary: json['summary'] as String? ?? '',
        publishedAt: json['published_at'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'url': url,
        'imageUrl': imageUrl,
        'newsSite': newsSite,
        'summary': summary,
        'publishedAt': publishedAt,
      };
}