class CleaningTask {
  final int? id;
  final String activityName;
  final String area;
  final String description;
  final String scheduledDate;
  final String scheduledTime;
  final String status;
  final String priority;
  final String createdAt;

  CleaningTask({
    this.id,
    required this.activityName,
    required this.area,
    required this.description,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.status,
    required this.priority,
    required this.createdAt,
  });

  // Mengubah objek menjadi Map untuk SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'activity_name': activityName,
      'area': area,
      'description': description,
      'scheduled_date': scheduledDate,
      'scheduled_time': scheduledTime,
      'status': status,
      'priority': priority,
      'created_at': createdAt,
    };
  }

  // Mengubah Map dari SQLite menjadi objek
  factory CleaningTask.fromMap(Map<String, dynamic> map) {
    return CleaningTask(
      id: map['id'],
      activityName: map['activity_name'],
      area: map['area'],
      description: map['description'] ?? '',
      scheduledDate: map['scheduled_date'] ?? '',
      scheduledTime: map['scheduled_time'] ?? '',
      status: map['status'] ?? 'Belum selesai',
      priority: map['priority'] ?? 'Sedang',
      createdAt: map['created_at'] ?? '',
    );
  }
}