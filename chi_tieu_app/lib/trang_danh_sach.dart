
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'chi_tieu_model.dart';
import 'giao_dich.dart';
import 'trang_them_giao_dich.dart';
import 'trang_thong_ke.dart';

class TrangDanhSach extends StatelessWidget {
  const TrangDanhSach({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ChiTieuModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý chi tiêu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Thống kê',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TrangThongKe(),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Text(
                'Số dư: ${model.soDu.toStringAsFixed(0)} đ',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: model.danhSach.isEmpty
          ? const Center(
              child: Text('Chưa có giao dịch nào'),
            )
          : ListView.builder(
              itemCount: model.danhSach.length,
              itemBuilder: (context, index) {
                final gd = model.danhSach[index];
                final laThu = gd.loai == LoaiGiaoDich.thu;

                return ListTile(
                  leading: Icon(
                    laThu
                        ? Icons.arrow_downward
                        : Icons.arrow_upward,
                    color: laThu ? Colors.green : Colors.red,
                  ),
                  title: Text(gd.moTa),
                  subtitle: Text(
                    '${gd.ngay.day}/${gd.ngay.month}/${gd.ngay.year}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${laThu ? '+' : '-'}${gd.soTien.toStringAsFixed(0)} đ',
                        style: TextStyle(
                          color: laThu ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          context.read<ChiTieuModel>().xoa(gd);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TrangThemGiaoDich(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
