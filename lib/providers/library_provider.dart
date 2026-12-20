import 'package:flutter/material.dart';

class LibraryProvider extends ChangeNotifier {
  final Set<String> _idGameDimiliki = {};

  int get jumlah => _idGameDimiliki.length;

  bool sudahDimiliki(String id) => _idGameDimiliki.contains(id);

  void tambah(String id) {
    if (_idGameDimiliki.add(id)) notifyListeners();
  }

  void hapus(String id) {
    if (_idGameDimiliki.remove(id)) notifyListeners();
  }
}
