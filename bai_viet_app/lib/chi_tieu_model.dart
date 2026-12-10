
import 'package:flutter/foundation.dart';
import 'giao_dich.dart';

class ChiTieuModel extends ChangeNotifier {
  final List<GiaoDich> _ds = [];

  List<GiaoDich> get danhSach => List.unmodifiable(_ds.reversed);

  double get tongThu => _ds
      .where((g) => g.loai == LoaiGiaoDich.thu)
      .fold(0.0, (tong, g) => tong + g.soTien);

  double get tongChi => _ds
      .where((g) => g.loai == LoaiGiaoDich.chi)
      .fold(0.0, (tong, g) => tong + g.soTien);

  double get soDu => tongThu - tongChi;

  void them(GiaoDich gd) {
    _ds.add(gd);
    notifyListeners();
  }

  void xoa(GiaoDich gd) {
    _ds.remove(gd);
    notifyListeners();
  }
}
