import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../models/workout.dart';

class WorkoutDbService {
  static final WorkoutDbService _instance = WorkoutDbService._internal();
  factory WorkoutDbService() => _instance;
  WorkoutDbService._internal();

  Database? _db;
  // Simple in-memory store for web where sqflite/path_provider are unsupported
  final List<Workout> _memoryStore = [];

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Database access is not supported on web.');
    }
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'workouts.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE workouts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            type TEXT,
            durationMinutes INTEGER,
            date TEXT,
            calories INTEGER,
            notes TEXT,
            imagePath TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertWorkout(Workout workout) async {
    if (kIsWeb) {
      // emulate auto-increment id
      final newId = (_memoryStore.isEmpty
          ? 1
          : (_memoryStore.last.id ?? _memoryStore.length) + 1);
      final w = Workout(
        id: newId,
        title: workout.title,
        type: workout.type,
        durationMinutes: workout.durationMinutes,
        date: workout.date,
        calories: workout.calories,
        notes: workout.notes,
        imagePath: workout.imagePath,
      );
      _memoryStore.add(w);
      return newId;
    }
    final db = await database;
    return await db.insert('workouts', workout.toMap());
  }

  Future<List<Workout>> getAllWorkouts() async {
    if (kIsWeb) {
      final sorted = [..._memoryStore]
        ..sort((a, b) => b.date.compareTo(a.date));
      return sorted;
    }
    final db = await database;
    final result = await db.query('workouts', orderBy: 'date DESC');
    return result.map((m) => Workout.fromMap(m)).toList();
  }

  Future<int> updateWorkout(Workout workout) async {
    if (kIsWeb) {
      final idx = _memoryStore.indexWhere((w) => w.id == workout.id);
      if (idx == -1) return 0;
      _memoryStore[idx] = workout;
      return 1;
    }
    final db = await database;
    return await db.update(
      'workouts',
      workout.toMap(),
      where: 'id = ?',
      whereArgs: [workout.id],
    );
  }

  Future<int> deleteWorkout(int id) async {
    if (kIsWeb) {
      final before = _memoryStore.length;
      _memoryStore.removeWhere((w) => w.id == id);
      return before - _memoryStore.length;
    }
    final db = await database;
    return await db.delete('workouts', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Workout>> getWorkoutsByDateRange(
    DateTime from,
    DateTime to,
  ) async {
    if (kIsWeb) {
      final filtered = _memoryStore
          .where((w) => !w.date.isBefore(from) && !w.date.isAfter(to))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
      return filtered;
    }
    final db = await database;
    final result = await db.query(
      'workouts',
      where: 'date >= ? AND date <= ?',
      whereArgs: [from.toIso8601String(), to.toIso8601String()],
      orderBy: 'date DESC',
    );
    return result.map((m) => Workout.fromMap(m)).toList();
  }
}
