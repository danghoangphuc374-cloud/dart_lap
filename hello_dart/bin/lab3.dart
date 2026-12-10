String gioiThieu(String ten, [String? biDanh]) {
  if (biDanh == null) {
    return 'Toi la $ten';
  }
  return 'Toi la $ten, biet danh $biDanh';
}

double tinhDiemTB({
  required double giuaKy,
  required double cuoiKy,
  double heSoCK = 0.6,
}) {
  return giuaKy * (1 - heSoCK) + cuoiKy * heSoCK;
}

final List<Map<String, dynamic>> sinhVien = [
  {'ten': 'An', 'diem': 8.5},
  {'ten': 'Binh', 'diem': 6.0},
  {'ten': 'Chi', 'diem': 9.2},
];

void inDanhSachSinhVien() {
  for (final sv in sinhVien) {
    print('${sv['ten']}: ${sv['diem']}');
  }

  final diemCaoNhat = sinhVien
      .map((sv) => sv['diem'] as double)
      .reduce((a, b) => a > b ? a : b);

  print('Diem cao nhat: $diemCaoNhat');

  final sinhVienGioi = sinhVien.where((sv) => sv['diem'] >= 8.0);

  print('Danh sach sinh vien gioi:');
  for (final sv in sinhVienGioi) {
    print('${sv['ten']}: ${sv['diem']}');
  }
}

void main() {
  print(gioiThieu('An'));
  print(gioiThieu('Binh', 'Bin'));

  print('Diem TB 1: ${tinhDiemTB(giuaKy: 8, cuoiKy: 9)}');

  print(
    'Diem TB 2: ${tinhDiemTB(giuaKy: 7, cuoiKy: 8, heSoCK: 0.5)}',
  );
  inDanhSachSinhVien();
  demTanSuatChu('lap trinh dart va flutter');
  print(xepLoaiAnToan(8.5));
print(xepLoaiAnToan(3.0));
print(xepLoaiAnToan(-2));
print(xepLoaiAnToan(15));
final dsSo = <num>[1, 2, 3, 4, 5];

print('Tong bang vong lap: ${tinhTongList(dsSo)}');

final tongFold = dsSo.fold<num>(0, (a, b) => a + b);
print('Tong bang fold: $tongFold');
lietKeXepLoai();
try {
  print('Diem cao nhat: ${timDiemCaoNhat(sinhVien)}');
  print('Kiem tra danh sach rong:');
  timDiemCaoNhat([]);
} on DanhSachRongException catch (e) {
  print('Loi: $e');
}
sapXepSinhVien();
}

void demTanSuatChu(String cauVan) {
  final Map<String, int> tanSuat = {};

  for (final ky in cauVan.toLowerCase().split('')) {
    if (ky == ' ') continue;

    tanSuat[ky] = (tanSuat[ky] ?? 0) + 1;
  }

  tanSuat.forEach((k, v) => print("'$k' xuat hien $v lan"));
}

class DiemKhongHopLeException implements Exception {
  final String message;

  DiemKhongHopLeException(this.message);
}

String xepLoaiAnToan(double diem) {
  try {
    if (diem < 0 || diem > 10) {
      throw DiemKhongHopLeException(
        'Diem $diem nam ngoai [0, 10]',
      );
    }

    return diem >= 5 ? 'Dat' : 'Khong dat';
  } on DiemKhongHopLeException catch (e) {
    return 'Loi: ${e.message}';
  } finally {
    print('Da kiem tra xong diem $diem');
  }
}

num tinhTongList(List<num> ds) {
  num tong = 0;

  for (final so in ds) {
    tong += so;
  }

  return tong;
}

void lietKeXepLoai() {
  final Set<String> xepLoai = {};

  for (final sv in sinhVien) {
    final double diem = sv['diem'] as double;

    if (diem >= 8) {
      xepLoai.add('Gioi');
    } else if (diem >= 6.5) {
      xepLoai.add('Kha');
    } else if (diem >= 5) {
      xepLoai.add('Trung binh');
    } else {
      xepLoai.add('Khong dat');
    }
  }

  print('Cac muc xep loai: $xepLoai');
}

class DanhSachRongException implements Exception {
  final String message;

  DanhSachRongException(this.message);

  @override
  String toString() => message;
}

double timDiemCaoNhat(List<Map<String, dynamic>> ds) {
  if (ds.isEmpty) {
    throw DanhSachRongException('Danh sach sinh vien dang rong!');
  }

  return ds
      .map((sv) => sv['diem'] as double)
      .reduce((a, b) => a > b ? a : b);
}

void sapXepSinhVien() {
  sinhVien.sort((a, b) {
    final diemA = a['diem'] as double;
    final diemB = b['diem'] as double;

    return diemB.compareTo(diemA);
  });

  print('Danh sach sinh vien sau khi sap xep:');

  for (final sv in sinhVien) {
    print('${sv['ten']}: ${sv['diem']}');
  }
}
