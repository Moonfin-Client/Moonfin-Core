class NotificationHistoryItem {
  final String id;
  final String category;
  final String title;
  final String body;

  /// Where a tap goes, or empty when there's nowhere to go.
  final String route;
  final DateTime? createdAt;

  const NotificationHistoryItem({
    required this.id,
    required this.category,
    required this.title,
    required this.body,
    required this.route,
    this.createdAt,
  });

  /// Reads a key tolerating PascalCase, since Emby servers capitalize keys.
  static dynamic _value(Map<String, dynamic> json, String key) =>
      json[key] ?? json[key[0].toUpperCase() + key.substring(1)];

  static String _string(Map<String, dynamic> json, String key) {
    final value = _value(json, key);
    return value is String ? value : '';
  }

  /// Null for an entry without an id, which can't be told apart from others.
  static NotificationHistoryItem? fromJson(Map<String, dynamic> json) {
    final id = _string(json, 'id');
    if (id.isEmpty) return null;
    return NotificationHistoryItem(
      id: id,
      category: _string(json, 'category'),
      title: _string(json, 'title'),
      body: _string(json, 'body'),
      route: _string(json, 'route').trim(),
      createdAt: DateTime.tryParse(_string(json, 'createdUtc'))?.toLocal(),
    );
  }
}
