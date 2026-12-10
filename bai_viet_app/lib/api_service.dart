
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'bai_viet.dart';

Future<List<BaiViet>> taiDanhSachBaiViet() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=15'),
  );

  if (response.statusCode != 200) {
    throw Exception(
      'Loi tai du lieu: ma HTTP ${response.statusCode}',
    );
  }

  final List<dynamic> duLieuJson = jsonDecode(response.body);

  return duLieuJson
      .map((item) => BaiViet.fromJson(item))
      .toList();
}
