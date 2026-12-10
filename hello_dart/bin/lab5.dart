Future<String> taiDuLieuNguoiDung(int id) async {
  print('Dang tai du lieu nguoi dung $id...');

  await Future.delayed(Duration(seconds: 2));

  return 'Nguoi dung #$id: Nguyen Van A';
}
Future<String> taiDuLieuCoTheLoi(int id) async {
  await Future.delayed(Duration(seconds: 1));

  if (id <= 0) {
    throw Exception('ID khong hop le: $id');
  }

  return 'Du lieu cho ID $id';
}
Stream<int> demNguoc(int tu) async* {
  for (var i = tu; i >= 0; i--) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}
Future<bool> moPhongDangNhap(String user, String pass) async {
  await Future.delayed(Duration(seconds: 1));

  if (pass == '123456') {
    return true;
  } else {
    throw Exception('Sai mat khau!');
  }
}
Stream<int> daySoNguyenTo(int gioiHan) async* {
  for (var n = 2; n <= gioiHan; n++) {
    var laNguyenTo = true;

    for (var i = 2; i * i <= n; i++) {
      if (n % i == 0) {
        laNguyenTo = false;
        break;
      }
    }

    if (laNguyenTo) {
      await Future.delayed(Duration(milliseconds: 500));
      yield n;
    }
  }
}
void main() async {
  await for (final so in daySoNguyenTo(20)) {
    print('So nguyen to: $so');
  }

  print('Ket thuc Stream!');
}