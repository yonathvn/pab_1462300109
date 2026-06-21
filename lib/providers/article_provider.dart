import 'package:flutter/foundation.dart';
import '../models/article_model.dart';
import '../services/api_service.dart';

class ArticleProvider extends ChangeNotifier {
  final _api = ApiService();

  List<Article> _articles = [];
  bool _isLoading = false;
  String? _error;

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadArticles() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _articles = await _api.fetchArticles();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}