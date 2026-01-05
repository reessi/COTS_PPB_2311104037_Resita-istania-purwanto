class TaskModel {
  final int? id;
  final String title;
  final String course;
  final String deadline;
  final String status;
  final String? note;
  final bool isDone;

  TaskModel({
    this.id,
    required this.title,
    required this.course,
    required this.deadline,
    required this.status,
    this.note,
    required this.isDone,
  });

  // WAJIB ADA: Untuk mengubah data API menjadi objek Flutter
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'] ?? '',
      course: json['course'] ?? '',
      deadline: json['deadline'] ?? '',
      status: json['status'] ?? 'BERJALAN',
      note: json['note'],
      isDone: json['is_done'] ?? false,
    );
  }

  // Untuk mengirim data ke API (Tambah Tugas)
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'course': course,
      'deadline': deadline,
      'status': status,
      'note': note,
      'is_done': isDone,
    };
  }
}