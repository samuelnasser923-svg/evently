/// A single event shown on the events list, details and edit screens.
class EventItem {
  EventItem({
    required this.id,
    required this.title,
    required this.description,
    required this.heroAsset,
    required this.date,
    required this.time,
    required this.category,
  });

  final String id;
  final String title;
  final String description;
  final String heroAsset;
  final DateTime date;
  final String time;

  /// Category chip key, e.g. `chipBook`.
  final String category;

  EventItem copyWith({
    String? title,
    String? description,
    DateTime? date,
    String? time,
    String? category,
  }) {
    return EventItem(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      heroAsset: heroAsset,
      date: date ?? this.date,
      time: time ?? this.time,
      category: category ?? this.category,
    );
  }
}
