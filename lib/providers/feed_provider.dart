import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/post.dart';
import '../utils/storage_util.dart';

class FeedProvider extends ChangeNotifier {
  final String storageKey = 'socialfeed_posts';
  final _uuid = const Uuid();
  List<Post> _posts = [];

  List<Post> get posts => List.unmodifiable(_posts);

  Future<void> loadFromPrefs() async {
    try {
      final jsonStr = await StorageUtil.getString(storageKey);
      if (jsonStr != null && jsonStr.isNotEmpty) {
        final List decoded = json.decode(jsonStr);
        _posts = decoded
            .map((e) => Post.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      } else {
        _posts = [];
      }
      notifyListeners();
    } catch (_) {
      // Ignore silently for production
    }
  }

  Future<void> saveToPrefs() async {
    try {
      final encoded = json.encode(_posts.map((p) => p.toMap()).toList());
      await StorageUtil.setString(storageKey, encoded);
    } catch (_) {
      // Ignore silently
    }
  }

  Future<void> addPost({
    required String username,
    required String caption,
    String? imagePath,
    String profileImageUrl = '',
  }) async {
    final post = Post(
      id: _uuid.v4(),
      username: username,
      profileImageUrl: profileImageUrl,
      timestamp: DateTime.now(),
      caption: caption,
      imagePath: imagePath,
      likes: 0,
      comments: [],
      isLiked: false,
    );

    _posts.insert(0, post);
    await saveToPrefs();
    notifyListeners();
  }

  Future<void> likePost(String postId) async {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;

    final post = _posts[idx];
    post.likes += 1;
    post.isLiked = true;

    await saveToPrefs();
    notifyListeners();
  }

  Future<void> addComment(String postId, String comment) async {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;

    _posts[idx].comments.add(comment);
    await saveToPrefs();
    notifyListeners();
  }

  Future<void> deletePost(String postId) async {
    _posts.removeWhere((p) => p.id == postId);
    await saveToPrefs();
    notifyListeners();
  }
}
