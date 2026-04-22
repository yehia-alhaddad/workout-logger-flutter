import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../models/goal.dart';

class GoalDbService {
  static final GoalDbService _instance = GoalDbService._internal();
  factory GoalDbService() => _instance;
  GoalDbService._internal();

  Database? _db;
  final List<Goal> _memoryStore = [];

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
    final path = join(dir.path, 'goals.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            type TEXT,
            targetValue INTEGER,
            currentValue INTEGER,
            period TEXT,
            startDate TEXT,
            endDate TEXT,
            isCompleted INTEGER,
            createdAt TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertGoal(Goal goal) async {
    if (kIsWeb) {
      final newId = (_memoryStore.isEmpty
          ? 1
          : (_memoryStore.last.id ?? _memoryStore.length) + 1);
      final g = goal.copyWith(id: newId);
      _memoryStore.add(g);
      return newId;
    }
    final db = await database;
    return await db.insert('goals', goal.toMap());
  }

  Future<List<Goal>> getAllGoals() async {
    if (kIsWeb) {
      return [..._memoryStore];
    }
    final db = await database;
    final result = await db.query('goals', orderBy: 'createdAt DESC');
    return result.map((map) => Goal.fromMap(map)).toList();
  }

  Future<int> updateGoal(Goal goal) async {
    if (kIsWeb) {
      final index = _memoryStore.indexWhere((g) => g.id == goal.id);
      if (index != -1) {
        _memoryStore[index] = goal;
        return 1;
      }
      return 0;
    }
    final db = await database;
    return await db.update(
      'goals',
      goal.toMap(),
      where: 'id = ?',
      whereArgs: [goal.id],
    );
  }

  Future<int> deleteGoal(int id) async {
    if (kIsWeb) {
      _memoryStore.removeWhere((g) => g.id == id);
      return 1;
    }
    final db = await database;
    return await db.delete(
      'goals',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Goal>> getActiveGoals() async {
    final goals = await getAllGoals();
    return goals.where((g) => !g.isCompleted && !g.isExpired).toList();
  }
}
