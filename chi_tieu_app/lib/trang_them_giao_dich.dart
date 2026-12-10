
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'chi_tieu_model.dart';
import 'giao_dich.dart';

class TrangThemGiaoDich extends StatefulWidget {
  const TrangThemGiaoDich({super.key});

  @override
  State<TrangThemGiaoDich> createState() => _TrangThemGiaoDichState();
}

class _TrangThemGiaoDichState extends State<TrangThemGiaoDich> {
  final _formKey = GlobalKey<FormState>();
  final _controllerMoTa = TextEditingController();
  final _controllerSoTien = TextEditingController();

  LoaiGiaoDich _loai = LoaiGiaoDich.chi;

  @override
  void dispose() {
    _controllerMoTa.dispose();
    _controllerSoTien.dispose();
    super.dispose();
  }

  void _luuGiaoDich() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final soTien = double.tryParse(_controllerSoTien.text.trim());

    if (soTien == null || soTien <= 0) {
      return;
    }

    final giaoDich = GiaoDich(
      moTa: _controllerMoTa.text.trim(),
      soTien: soTien,
      loai: _loai,
    );

    context.read<ChiTieuModel>().them(giaoDich);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thêm giao dịch'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _controllerMoTa,
                decoration: const InputDecoration(
                  labelText: 'Mô tả giao dịch',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Vui lòng nhập mô tả';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _controllerSoTien,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Số tiền',
                  suffixText: 'đ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final soTien = double.tryParse(value?.trim() ?? '');

                  if (soTien == null || soTien <= 0) {
                    return 'Số tiền phải lớn hơn 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Loại giao dịch',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              RadioGroup<LoaiGiaoDich>(
                groupValue: _loai,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _loai = value;
                    });
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<LoaiGiaoDich>(
                      title: Text('Khoản thu'),
                      value: LoaiGiaoDich.thu,
                    ),
                    RadioListTile<LoaiGiaoDich>(
                      title: Text('Khoản chi'),
                      value: LoaiGiaoDich.chi,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _luuGiaoDich,
                  child: const Text('Lưu giao dịch'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
