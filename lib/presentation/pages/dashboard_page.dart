import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/task_controller.dart';
import '../../design_system/styles.dart';
import 'daftar_tugas_page.dart';
import 'tambah_tugas_page.dart';
import '../widgets/task_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<TaskController>().loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Tugas Besar", style: AppTypography.title),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DaftarTugasPage())),
                    child: const Text("Daftar Tugas"),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _summaryCard("Total Tugas", "${controller.tasks.length}"),
                  const SizedBox(width: 12),
                  _summaryCard("Selesai", "${controller.tasks.where((t) => t.isDone).length}"),
                ],
              ),
              const SizedBox(height: 24),
              const Text("Tugas Terdekat", style: AppTypography.title),
              Expanded(
                child: controller.isLoading 
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: controller.tasks.length > 3 ? 3 : controller.tasks.length,
                      itemBuilder: (context, index) => TaskCard(task: controller.tasks[index]),
                    ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(double.infinity, 48)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TambahTugasPage())),
                child: const Text("Tambah Tugas", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(String title, String count) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title), Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))]),
      ),
    );
  }
}