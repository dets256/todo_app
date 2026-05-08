class Task {
  final String id;
  final String title;
  final String description;
  final DateTime? date;
  final bool isDone;
  final String priority;
  final String category;
  final String icon;
  final String? image;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.date,
    this.image,
    required this.isDone,
    required this.priority,
    required this.category,
    required this.icon,
    
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: json['date'] != null
          ? DateTime.parse(json['date'])
          : null,
      isDone: json['is_done'] ?? false,
      priority: json['priority'] ?? 'low',
      category: json['category'] ?? 'other',
      icon: json['icon'] ?? 'task',
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson(String userId) {
    return {
      'title': title,
      'description': description,
      'date': date?.toIso8601String(),
      'is_done': isDone,
      'priority': priority,
      'category': category,
      'icon': icon,
      'user_id': userId,
      'image': image,
    };
  }
}