
enum LoaiGiaoDich { thu, chi }

class GiaoDich {
  final String moTa;
  final double soTien;
  final LoaiGiaoDich loai;
  final DateTime ngay;

  GiaoDich({
    required this.moTa,
    required this.soTien,
    required this.loai,
    DateTime? ngay,
  }) : ngay = ngay ?? DateTime.now();
}
