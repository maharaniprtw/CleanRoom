import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cleanroom_app/main.dart';
import 'package:cleanroom_app/models/cleaning_task.dart';
import 'package:cleanroom_app/data/repositories/cleaning_repository.dart';
import 'package:cleanroom_app/views/dashboard_screen.dart';
import 'package:cleanroom_app/viewmodels/cleaning_task_viewmodel.dart';

class FakeCleaningRepository implements CleaningRepository {
  @override
  Future<List<CleaningTask>> getTasks() async => [
    CleaningTask(
      id: 1,
      activityName: 'Menyapu lantai',
      area: 'Kamar tidur',
      description: 'Membersihkan kamar',
      scheduledDate: '2026-12-16',
      scheduledTime: '08:00',
      status: 'Belum selesai',
      priority: 'Tinggi',
      createdAt: DateTime.now().toIso8601String(),
    ),
    CleaningTask(
      id: 2,
      activityName: 'Mengepel lantai',
      area: 'Ruang tamu',
      description: 'Membersihkan ruang tamu',
      scheduledDate: '2026-12-16',
      scheduledTime: '09:00',
      status: 'Selesai',
      priority: 'Sedang',
      createdAt: DateTime.now().toIso8601String(),
    ),
  ];

  @override
  Future<int> addTask(CleaningTask task) async => 1;

  @override
  Future<int> updateTask(CleaningTask task) async => 1;

  @override
  Future<int> deleteTask(int id) async => 1;
}

void main() {
  testWidgets('Aplikasi CleanRoom dapat ditampilkan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    await tester.pumpAndSettle();

    expect(find.byType(MyApp), findsOneWidget);
  });

  testWidgets('Dashboard menampilkan tampilan utama', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          cleaningRepositoryProvider.overrideWithValue(
            FakeCleaningRepository(),
          ),
        ],
        child: const MaterialApp(home: DashboardScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('CleanRoom'), findsOneWidget);
    expect(find.text('Selamat Datang!'), findsOneWidget);
    expect(find.text('Total Jadwal'), findsOneWidget);
    expect(find.text('Belum Selesai'), findsOneWidget);
    expect(find.text('Menyapu lantai'), findsOneWidget);
    expect(find.text('Mengepel lantai'), findsOneWidget);
  });

  testWidgets('Dashboard dapat membuka Daftar Jadwal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          cleaningRepositoryProvider.overrideWithValue(
            FakeCleaningRepository(),
          ),
        ],
        child: const MaterialApp(home: DashboardScreen()),
      ),
    );

    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Daftar Jadwal'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Jadwal'), findsOneWidget);
    expect(find.text('Menyapu lantai'), findsOneWidget);
    expect(find.text('Mengepel lantai'), findsOneWidget);
  });
}
