
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'chi_tieu_model.dart';

class TrangThongKe extends StatelessWidget {
  const TrangThongKe({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ChiTieuModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thống kê chi tiêu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.trending_up,
                  color: Colors.green,
                ),
                title: const Text('Tổng thu'),
                trailing: Text(
                  '${model.tongThu.toStringAsFixed(0)} đ',
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.trending_down,
                  color: Colors.red,
                ),
                title: const Text('Tổng chi'),
                trailing: Text(
                  '${model.tongChi.toStringAsFixed(0)} đ',
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: const Text('Số dư hiện tại'),
                trailing: Text(
                  '${model.soDu.toStringAsFixed(0)} đ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Tỷ lệ thu và chi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text('Tổng thu'),
            LinearProgressIndicator(
              value: _tyLe(
                model.tongThu,
                model.tongThu + model.tongChi,
              ),
              color: Colors.green,
              minHeight: 12,
            ),
            const SizedBox(height: 16),
            const Text('Tổng chi'),
            LinearProgressIndicator(
              value: _tyLe(
                model.tongChi,
                model.tongThu + model.tongChi,
              ),
              color: Colors.red,
              minHeight: 12,
            ),
          ],
        ),
      ),
    );
  }

  double _tyLe(double giaTri, double tong) {
    if (tong == 0) return 0;
    return giaTri / tong;
  }
}
