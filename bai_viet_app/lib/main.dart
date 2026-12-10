
import 'package:flutter/material.dart';
import 'bai_viet.dart';
import 'api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài viết',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TrangBaiViet(),
    );
  }
}

class TrangBaiViet extends StatefulWidget {
  const TrangBaiViet({super.key});

  @override
  State<TrangBaiViet> createState() => _TrangBaiVietState();
}

class _TrangBaiVietState extends State<TrangBaiViet> {
  late Future<List<BaiViet>> _future;

  @override
  void initState() {
    super.initState();
    _future = taiDanhSachBaiViet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách bài viết'),
      ),
      body: FutureBuilder<List<BaiViet>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Đã có lỗi: ${snapshot.error}'),
            );
          }

          final ds = snapshot.data!;

          return ListView.builder(
            itemCount: ds.length,
            itemBuilder: (context, index) => ListTile(
              leading: CircleAvatar(
                child: Text('${ds[index].id}'),
              ),
              title: Text(ds[index].tieuDe),
              subtitle: Text(
                ds[index].noiDung,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        },
      ),
    );
  }
}
