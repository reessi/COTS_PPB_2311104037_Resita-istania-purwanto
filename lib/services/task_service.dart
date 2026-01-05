import 'package:dio/dio.dart';
import '../models/task_model.dart';

class TaskService {
  final Dio _dio = Dio();
  
  // URL dan Key dari API DOCS Anda
  final String baseUrl = "https://rpblbedyqmnzpowbumzd.supabase.co/rest/v1/tasks";
  final String apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJwYmxiZWR5cW1uenBvd2J1bXpkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzYwOTU1NTUsImV4cCI6MjA1MTY3MTU1NX0.QaMJIyhqZcPorbFUpImZAynz3o2I0xDfq_exf2wUrTs";

  // API 1: GET (Ambil Semua Tugas)
  Future<List<TaskModel>> fetchTasks() async {
    try {
      final response = await _dio.get(
        baseUrl,
        options: Options(headers: {
          'apikey': apiKey,
          'Authorization': 'Bearer $apiKey',
        }),
      );
      return (response.data as List).map((e) => TaskModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Gagal mengambil data: $e");
    }
  }

  // API 2: POST (Tambah Tugas Baru)
  Future<void> addTask(TaskModel task) async {
    try {
      await _dio.post(
        baseUrl,
        data: task.toJson(),
        options: Options(headers: {
          'apikey': apiKey,
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'Prefer': 'return=representation',
        }),
      );
    } catch (e) {
      throw Exception("Gagal menambah tugas: $e");
    }
  }

  // API 3: PATCH (Update Status/Catatan)
  Future<void> updateTaskStatus(int id, bool isDone, String status, {String? note}) async {
    try {
      await _dio.patch(
        "$baseUrl?id=eq.$id",
        data: {
          'is_done': isDone,
          'status': status,
          if (note != null) 'note': note,
        },
        options: Options(headers: {
          'apikey': apiKey,
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        }),
      );
    } catch (e) {
      throw Exception("Gagal update data: $e");
    }
  }
}