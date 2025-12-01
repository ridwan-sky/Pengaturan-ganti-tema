import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Tema extends ChangeNotifier {
  ThemeMode _tema = ThemeMode.light;
  ThemeMode get tema => _tema;

  bool get temaGelap => _tema == ThemeMode.dark;

  String _nama = "";
  String get nama => _nama;

  Tema() {
    loadTema();
    loadNama();
  }

  void saklar(bool x) async {
    _tema = x ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setBool("TemaHp", x);
  }

  void loadTema() async {
    final pref = await SharedPreferences.getInstance();
    final isDark = pref.getBool("TemaHp") ?? false;

    _tema = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void simpanNama(String x) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("namaUser", x);
    _nama = x;
    notifyListeners();
  }

  void loadNama() async {
    final pref = await SharedPreferences.getInstance();
    _nama = pref.getString("namaUser") ?? "M Ridwan"; // default nama awal
    notifyListeners();
  }
}
