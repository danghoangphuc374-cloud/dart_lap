class TaiKhoan {
  final String chuTaiKhoan;
  double soDu;

  TaiKhoan(this.chuTaiKhoan, {this.soDu = 0});

  void napTien(double soTien) {
    soDu += soTien;
    print('$chuTaiKhoan nap $soTien, so du moi: $soDu');
  }

  bool rutTien(double soTien) {
    if (soTien > soDu) {
      print('$chuTaiKhoan rut that bai: khong du so du');
      return false;
    }
    soDu -= soTien;
    return true;
  }

  @override
  String toString() => 'TaiKhoan($chuTaiKhoan, so du: $soDu)';
}

class TaiKhoanTietKiem extends TaiKhoan {
  final double laiSuatNam;

  TaiKhoanTietKiem(
    super.chuTaiKhoan,
    this.laiSuatNam, {
    super.soDu,
  });

  void congLaiThang() {
    final tien = soDu * laiSuatNam / 12;
    napTien(tien);
  }

  @override
  bool rutTien(double soTien) {
    print('Luu y: rut tu tai khoan tiet kiem co the mat lai suat.');
    return super.rutTien(soTien);
  }
}
abstract class CoTheInSaoKe {
  String inSaoKe();
}

class TaiKhoanThanhToan extends TaiKhoan implements CoTheInSaoKe {
  TaiKhoanThanhToan(super.chuTaiKhoan, {super.soDu});

  @override
  String inSaoKe() => 'Sao ke: $chuTaiKhoan - So du hien tai: $soDu';
}
mixin GhiNhatKy {
  final List<String> nhatKy = [];

  void ghi(String noiDung) {
    nhatKy.add(noiDung);
    print('[LOG] $noiDung');
  }
}
mixin KiemTraGianLan {
  void canhBao(double soTien) {
    if (soTien > 50000000) {
      print('[CANH BAO] Giao dich rut tien lon hon 50 trieu!');
    }
  }
}
class TaiKhoanVIP extends TaiKhoan
    with GhiNhatKy, KiemTraGianLan {

  TaiKhoanVIP(super.chuTaiKhoan, {super.soDu});

  @override
  void napTien(double soTien) {
    super.napTien(soTien);
    ghi('Nap $soTien vao tai khoan VIP');
  }

  @override
  bool rutTien(double soTien) {
    canhBao(soTien);
    return super.rutTien(soTien);
  }
}
class TaiKhoanTraGop extends TaiKhoan {
  double soNoConLai;

  TaiKhoanTraGop(
    super.chuTaiKhoan, {
    super.soDu,
    this.soNoConLai = 0,
  });

  @override
  bool rutTien(double soTien) {
    if (!super.rutTien(soTien)) {
      return false;
    }

    if (soNoConLai > 0) {
      soNoConLai -= soTien;

      if (soNoConLai < 0) {
        soNoConLai = 0;
      }
    }

    print('So no con lai: $soNoConLai');
    return true;
  }
}
void inTongKet(List<TaiKhoan> danhSach) {
  print('\n===== BAO CAO TONG KET TAI KHOAN =====');

  for (var taiKhoan in danhSach) {
    print(taiKhoan.toString());
  }

  print('======================================');
}
void main() {
  final taiKhoan = TaiKhoan('Nguyen Van A', soDu: 1000000);

  taiKhoan.napTien(500000);
  taiKhoan.rutTien(200000);
  taiKhoan.rutTien(2000000);

  print(taiKhoan);
  final tietKiem = TaiKhoanTietKiem(
  'Tran Van B',
  0.06,
  soDu: 10000000,
);

tietKiem.congLaiThang();
tietKiem.congLaiThang();
tietKiem.rutTien(1000000);

print(tietKiem);
final thanhToan = TaiKhoanThanhToan(
  'Le Van C',
  soDu: 2000000,
);

print(thanhToan.inSaoKe());
final vip = TaiKhoanVIP('Pham Van D', soDu: 5000000);

vip.napTien(1000000);
vip.napTien(2000000);

print(vip.nhatKy);
final traGop = TaiKhoanTraGop(
  'Nguyen Van E',
  soDu: 10000000,
  soNoConLai: 5000000,
);

traGop.rutTien(2000000);
print(traGop);
final danhSach = <TaiKhoan>[
  taiKhoan,
  tietKiem,
  thanhToan,
  vip,
  traGop,
];

inTongKet(danhSach);
vip.rutTien(60000000);
}
