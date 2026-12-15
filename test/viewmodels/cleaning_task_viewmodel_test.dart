import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cleanroom_app/models/cleaning_task.dart';
import 'package:cleanroom_app/data/repositories/cleaning_repository.dart';
import 'package:cleanroom_app/data/repositories/fake_cleaning_repository.dart';
import 'package:cleanroom_app/viewmodels/cleaning_task_viewmodel.dart';

// Repository kosong untuk menguji kondisi data kosong.
class EmptyCleaningRepository implements CleaningRepository {
  @override
  Future<List<CleaningTask>> getTasks() async {
    return [];
  }

  @override
  Future<int> addTask(CleaningTask task) async {
    return 0;
  }

  @override
  Future<int> updateTask(CleaningTask task) async {
    return 0;
  }

  @override
  Future<int> deleteTask(int id) async {
    return 0;
  }
}

void main() {
  late FakeCleaningRepository fakeRepository;
  late ProviderContainer container;

  setUp(() {
    fakeRepository = FakeCleaningRepository();

    container = ProviderContainer(
      overrides: [
        cleaningRepositoryProvider.overrideWith(
          (ref) => fakeRepository,
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  // Test 1: Mengambil daftar jadwal.
  test('berhasil mengambil daftar jadwal', () async {
    final tasks = await container.read(
      cleaningTaskViewModelProvider.future,
    );

    expect(tasks.length, 2);
    expect(tasks.first.activityName, 'Menyapu lantai');
  });

  // Test 2: Menambahkan jadwal.
  test('berhasil menambahkan jadwal', () async {
    final viewModel = container.read(
      cleaningTaskViewModelProvider.notifier,
    );

    await viewModel.addTask(
      activityName: 'Membersihkan jendela',
      area: 'Ruang tamu',
      scheduledDate: '2026-12-20',
      scheduledTime: '10:00',
    );

    final tasks = await container.read(
      cleaningTaskViewModelProvider.future,
    );

    expect(tasks.length, 3);
    expect(tasks.last.activityName, 'Membersihkan jendela');
    expect(tasks.last.status, 'Belum selesai');
    expect(tasks.last.priority, 'Sedang');
  });

  // Test 3: Menolak nama kegiatan kosong.
  test('menolak nama kegiatan kosong', () async {
    final viewModel = container.read(
      cleaningTaskViewModelProvider.notifier,
    );

    final result = viewModel.validateTask(
      activityName: '',
      area: 'Kamar tidur',
      scheduledDate: '2026-12-20',
      scheduledTime: '08:00',
    );

    expect(result, 'Nama kegiatan wajib diisi.');
  });

  // Test 4: Menolak area kosong.
  test('menolak area kosong', () async {
    final viewModel = container.read(
      cleaningTaskViewModelProvider.notifier,
    );

    final result = viewModel.validateTask(
      activityName: 'Menyapu',
      area: '',
      scheduledDate: '2026-12-20',
      scheduledTime: '08:00',
    );

    expect(result, 'Area wajib diisi.');
  });

  // Test 5: Menghapus jadwal.
  test('berhasil menghapus jadwal', () async {
    final viewModel = container.read(
      cleaningTaskViewModelProvider.notifier,
    );

    await viewModel.deleteTask(1);

    final tasks = await container.read(
      cleaningTaskViewModelProvider.future,
    );

    expect(tasks.length, 1);
    expect(tasks.any((task) => task.id == 1), false);
  });

  // Test 6: Menghasilkan daftar kosong.
  test('menghasilkan daftar kosong ketika tidak ada jadwal', () async {
    final emptyContainer = ProviderContainer(
      overrides: [
        cleaningRepositoryProvider.overrideWith(
          (ref) => EmptyCleaningRepository(),
        ),
      ],
    );

    addTearDown(emptyContainer.dispose);

    final tasks = await emptyContainer.read(
      cleaningTaskViewModelProvider.future,
    );

    expect(tasks, isEmpty);
  });
}
