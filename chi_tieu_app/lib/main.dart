
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'chi_tieu_model.dart';
import 'trang_danh_sach.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ChiTieuModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quản lý chi tiêu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const TrangDanhSach(),
    );
  }
}
