class Workout {
  final int? id;
  final String title;
  final String type;
  final int durationMinutes;
  final DateTime date;
  final int? calories;
  final String? notes;
  final String? imagePath;

  Workout({
    this.id,
    required this.title,
    required this.type,
    required this.durationMinutes,
    required this.date,
    this.calories,
    this.notes,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'durationMinutes': durationMinutes,
      'date': date.toIso8601String(),
      'calories': calories,
      'notes': notes,
      'imagePath': imagePath,
    };
  }

  factory Workout.fromMap(Map<String, dynamic> map) {
    return Workout(
      id: map['id'] as int?,
      title: map['title'] as String,
      type: map['type'] as String,
      durationMinutes: map['durationMinutes'] as int,
      date: DateTime.parse(map['date'] as String),
      calories: map['calories'] as int?,
      notes: map['notes'] as String?,
      imagePath: map['imagePath'] as String?,
    );
  }
}
