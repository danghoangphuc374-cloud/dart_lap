import 'theme_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'todo_model.dart';

// Man hinh danh sach cong viec
class TrangDanhSach extends StatelessWidget {
  const TrangDanhSach({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TodoModel>();

    return Scaffold(
     appBar: AppBar(
  title: Text('Con lai: ${model.soConLai} viec'),
  actions: [
    IconButton(
      icon: Icon(
        context.watch<ThemeModel>().isDark
            ? Icons.light_mode
            : Icons.dark_mode,
      ),
      onPressed: () {
        context.read<ThemeModel>().toggleTheme();
      },
    ),
  ],
),
      body: ListView.builder(
        itemCount: model.danhSach.length,
        itemBuilder: (context, index) {
          final cv = model.danhSach[index];

          return ListTile(
            leading: Checkbox(
              value: cv.hoanThanh,
              onChanged: (_) {
                context.read<TodoModel>().toggle(index);
              },
            ),
            title: Text(
              cv.tieuDe,
             style: TextStyle(
  decoration: cv.hoanThanh
      ? TextDecoration.lineThrough
      : TextDecoration.none,
  color: cv.hoanThanh ? Colors.grey : null,
),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<TodoModel>().xoa(index);
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TrangChiTiet(index: index),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _hienHopThoaiThem(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  // Hien hop thoai them cong viec
  void _hienHopThoaiThem(BuildContext context) {
    final ctl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Cong viec moi'),
        content: TextField(
          controller: ctl,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<TodoModel>().them(ctl.text);
              Navigator.pop(context);
              ctl.dispose();
            },
            child: const Text('Them'),
          ),
        ],
      ),
    );
  }
}

// Man hinh chi tiet cong viec
class TrangChiTiet extends StatelessWidget {
  final int index;

  const TrangChiTiet({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final cv = context.watch<TodoModel>().danhSach[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiet cong viec'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tieu de: ${cv.tieuDe}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              'Trang thai: ${cv.hoanThanh ? "Da xong" : "Chua xong"}',
            ),
            const SizedBox(height: 24),

            // Nut sua tieu de
            ElevatedButton(
              onPressed: () {
                _hienHopThoaiSua(context, cv.tieuDe);
              },
              child: const Text('Sua'),
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Quay lai'),
            ),
          ],
        ),
      ),
    );
  }

  // Hop thoai sua tieu de
  void _hienHopThoaiSua(BuildContext context, String tieuDeCu) {
    final ctl = TextEditingController(text: tieuDeCu);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Sua cong viec'),
        content: TextField(
          controller: ctl,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Huy'),
          ),
          TextButton(
            onPressed: () {
              context.read<TodoModel>().suaTieuDe(index, ctl.text);
              Navigator.pop(context);
              ctl.dispose();
            },
            child: const Text('Luu'),
          ),
        ],
      ),
    );
  }
}
// Ung dung chinh
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
      ),

      themeMode: themeModel.isDark
          ? ThemeMode.dark
          : ThemeMode.light,

      home: const TrangDanhSach(),
    );
  }
}
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TodoModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}