import 'dart:io';
String phanLoaiKyTu(String kyTu) {
  if (kyTu.length != 1) {
    return 'Ky tu khong hop le';
  }

  final k = kyTu.toLowerCase();

  if ('aeiou'.contains(k)) {
    return 'Nguyen am';
  } else if (RegExp(r'^[a-z]$').hasMatch(k)) {
    return 'Phu am';
  } else if (RegExp(r'^[0-9]$').hasMatch(k)) {
    return 'Chu so';
  } else {
    return 'Ky tu khong hop le';
  }
}
bool kiemTraNamNhuan(int nam) {
  if (nam % 400 == 0) {
    return true;
  } else if (nam % 100 == 0) {
    return false;
  } else if (nam % 4 == 0) {
    return true;
  } else {
    return false;
  }
}
void inSoNguyenTo(int gioiHan) {
  for (var n = 2; n <= gioiHan; n++) {
    var laSoNguyenTo = true;

    for (var i = 2; i * i <= n; i++) {
      if (n % i == 0) {
        laSoNguyenTo = false;
        break;
      }
    }

    if (laSoNguyenTo) {
      print('$n la so nguyen to');
    }
  }
}
String tenThu(int soThu) {
  switch (soThu) {
    case 2:
      return 'Thu Hai';
    case 3:
      return 'Thu Ba';
    case 7:
      return 'Chu Nhat';
    default:
      return 'Khong xac dinh';
  }
}
String xepLoai(double diem) {
  if (diem >= 9.0) {
    return 'Xuat sac';
  } else if (diem >= 8.0) {
    return 'Gioi';
  } else if (diem >= 6.5) {
    return 'Kha';
  } else if (diem >= 5.0) {
    return 'Trung binh';
  } else {
    return 'Yeu';
  }
}
void main() {
  var diem = 8.5;
  final monHoc = 'Dart & Flutter';
  const soTinChi = 3;
  String? ghiChu;
print('Xep loai: ${xepLoai(8.5)}');
print('Xep loai: ${xepLoai(6.0)}');
  print('Mon: $monHoc ($soTinChi tin chi) - Diem: $diem');
  print('Ghi chu: ${ghiChu ?? "khong co"}');
  print('Thu: ${tenThu(2)}');
print('Thu: ${tenThu(3)}');
print('Thu: ${tenThu(7)}');
print('Thu: ${tenThu(5)}');
inSoNguyenTo(30);
var i = 1;
var tongChan = 0;

while (i <= 100) {
  if (i % 2 == 0) {
    tongChan += i;
  }
  i++;
}

print('Tong cac so chan tu 1 den 100: $tongChan');
print('2024 la nam nhuan: ${kiemTraNamNhuan(2024)}');
print('2025 la nam nhuan: ${kiemTraNamNhuan(2025)}');
print('2000 la nam nhuan: ${kiemTraNamNhuan(2000)}');
print('1900 la nam nhuan: ${kiemTraNamNhuan(1900)}');
print('a: ${phanLoaiKyTu('a')}');
print('B: ${phanLoaiKyTu('B')}');
print('7: ${phanLoaiKyTu('7')}');
print('@: ${phanLoaiKyTu('@')}');
print('7 / 2 = ${7 / 2}');
print('7 ~/ 2 = ${7 ~/ 2}');
print('-7 ~/ 2 = ${-7 ~/ 2}');
stdout.write('Nhap chieu cao tam giac: ');
int? chieuCao = int.tryParse(stdin.readLineSync() ?? '');

if (chieuCao != null && chieuCao > 0) {
  for (var i = 1; i <= chieuCao; i++) {
    print('${' ' * (chieuCao - i)}${'*' * (2 * i - 1)}');
  }
} else {
  print('Chieu cao khong hop le');
}
}