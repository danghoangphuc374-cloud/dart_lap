
import 'package:flutter/foundation.dart';

class CongViec {
  String tieuDe;
  bool hoanThanh;

  CongViec(this.tieuDe, {this.hoanThanh = false});
}

class TodoModel extends ChangeNotifier {
  final List<CongViec> _ds = [];

  List<CongViec> get danhSach => List.unmodifiable(_ds);

  void them(String tieuDe) {
    if (tieuDe.trim().isEmpty) return;

    _ds.add(CongViec(tieuDe.trim()));
    notifyListeners();
  }

  void toggle(int index) {
    _ds[index].hoanThanh = !_ds[index].hoanThanh;
    notifyListeners();
  }

  void xoa(int index) {
    _ds.removeAt(index);
    notifyListeners();
  }
void suaTieuDe(int index, String tieuDeMoi) {
  if (tieuDeMoi.trim().isEmpty) return;

  _ds[index].tieuDe = tieuDeMoi.trim();
  notifyListeners();
}
  int get soConLai =>
      _ds.where((cv) => !cv.hoanThanh).length;
}
