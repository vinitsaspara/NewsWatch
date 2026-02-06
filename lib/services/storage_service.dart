import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static const String _keyBookmarks = 'bookmarked_articles';
  static const String _keyLikedArticles = 'liked_articles';
  static const String _keyRecentSearches = 'recent_searches';

  // Bookmark management
  Future<List<String>> getBookmarkedArticleIds() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarksJson = prefs.getString(_keyBookmarks);
    if (bookmarksJson != null) {
      return List<String>.from(json.decode(bookmarksJson));
    }
    return [];
  }

  Future<void> addBookmark(String articleId) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = await getBookmarkedArticleIds();
    if (!bookmarks.contains(articleId)) {
      bookmarks.add(articleId);
      await prefs.setString(_keyBookmarks, json.encode(bookmarks));
    }
  }

  Future<void> removeBookmark(String articleId) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = await getBookmarkedArticleIds();
    bookmarks.remove(articleId);
    await prefs.setString(_keyBookmarks, json.encode(bookmarks));
  }

  Future<bool> isBookmarked(String articleId) async {
    final bookmarks = await getBookmarkedArticleIds();
    return bookmarks.contains(articleId);
  }

  // Like management
  Future<List<String>> getLikedArticleIds() async {
    final prefs = await SharedPreferences.getInstance();
    final likesJson = prefs.getString(_keyLikedArticles);
    if (likesJson != null) {
      return List<String>.from(json.decode(likesJson));
    }
    return [];
  }

  Future<void> toggleLike(String articleId) async {
    final prefs = await SharedPreferences.getInstance();
    final likes = await getLikedArticleIds();
    if (likes.contains(articleId)) {
      likes.remove(articleId);
    } else {
      likes.add(articleId);
    }
    await prefs.setString(_keyLikedArticles, json.encode(likes));
  }

  Future<bool> isLiked(String articleId) async {
    final likes = await getLikedArticleIds();
    return likes.contains(articleId);
  }

  // Search history
  Future<List<String>> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final searchesJson = prefs.getString(_keyRecentSearches);
    if (searchesJson != null) {
      return List<String>.from(json.decode(searchesJson));
    }
    return [];
  }

  Future<void> addSearch(String query) async {
    final prefs = await SharedPreferences.getInstance();
    final searches = await getRecentSearches();

    // Remove if already exists
    searches.remove(query);

    // Add to beginning
    searches.insert(0, query);

    // Keep only last 10 searches
    if (searches.length > 10) {
      searches.removeRange(10, searches.length);
    }

    await prefs.setString(_keyRecentSearches, json.encode(searches));
  }

  Future<void> removeSearch(String query) async {
    final prefs = await SharedPreferences.getInstance();
    final searches = await getRecentSearches();
    searches.remove(query);
    await prefs.setString(_keyRecentSearches, json.encode(searches));
  }

  Future<void> clearSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyRecentSearches);
  }
}
