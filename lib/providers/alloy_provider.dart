import 'package:flutter/material.dart';
import '../models/alloy.dart';
import '../data/db_helper.dart';

class AlloyProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper();
  List<Alloy> _alloys = [];
  bool loading = false;

  List<Alloy> get alloys => _alloys;

  Future<void> loadAlloys() async {
    loading = true;
    notifyListeners();
    _alloys = await _db.getAlloys();
    loading = false;
    notifyListeners();
  }

  Future<void> addAlloy(Alloy a) async {
    await _db.insertAlloy(a);
    await loadAlloys();
  }

  Future<void> updateAlloy(Alloy a) async {
    await _db.updateAlloy(a);
    await loadAlloys();
  }

  Future<void> deleteAlloy(int id) async {
    await _db.deleteAlloy(id);
    await loadAlloys();
  }
}
