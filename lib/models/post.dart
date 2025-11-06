class Post {
  final String id;
  final String username;
  final String caption;
  final String? imagePath;
  final String profileImageUrl;
  final DateTime timestamp;
  int likes;
  List<String> comments;
  bool isLiked;

  Post({
    required this.id,
    required this.username,
    required this.caption,
    this.imagePath,
    required this.profileImageUrl,
    required this.timestamp,
    this.likes = 0,
    this.comments = const [],
    this.isLiked = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'caption': caption,
      'imagePath': imagePath,
      'profileImageUrl': profileImageUrl,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'comments': comments,
      'isLiked': isLiked,
    };
  }

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'],
      username: map['username'],
      caption: map['caption'],
      imagePath: map['imagePath'],
      profileImageUrl: map['profileImageUrl'],
      timestamp: DateTime.parse(map['timestamp']),
      likes: map['likes'] ?? 0,
      comments: List<String>.from(map['comments'] ?? []),
      isLiked: map['isLiked'] ?? false,
    );
  }
}
