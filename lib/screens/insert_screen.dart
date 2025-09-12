import 'package:flutter/material.dart';
import '../models/shirt_model.dart';

class InsertScreen extends StatefulWidget {
  const InsertScreen({super.key});
  @override
  State<InsertScreen> createState() => _InsertScreenState();
}

class _InsertScreenState extends State<InsertScreen> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _chestSizeController = TextEditingController();
  final _storeNameController = TextEditingController();
  Brand? _selectedBrand;
  ShirtType? _selectedType;
  ShirtSize? _selectedSize;

  @override
  void dispose() {
    _priceController.dispose();
    _chestSizeController.dispose();
    _storeNameController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // --- แก้ไขชื่อไฟล์ default ที่นี่ ---
      final newShirt = Shirt(
        imagePath: 'assets/images/Shirt_A.png', // <-- ใช้ Shirt_A.png เป็นรูปหน้า default
        imagePathBack: 'assets/images/Shirt_B.png', // <-- ใช้ Shirt_B.png เป็นรูปหลัง default
        brand: _selectedBrand!,
        type: _selectedType!,
        size: _selectedSize!,
        chestSize: double.parse(_chestSizeController.text),
        price: int.parse(_priceController.text),
        storeName: _storeNameController.text,
      );
      // ----------------------------------
      
      Navigator.pop(context, newShirt);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่มข้อมูลเสื้อ")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                DropdownButtonFormField<Brand>(
                  value: _selectedBrand,
                  decoration: const InputDecoration(labelText: 'แบรนด์', border: OutlineInputBorder()),
                  items: Brand.values.map((b) => DropdownMenuItem(value: b, child: Text(b.name))).toList(),
                  onChanged: (v) => setState(() => _selectedBrand = v),
                  validator: (v) => v == null ? 'กรุณาเลือก' : null,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<ShirtType>(
                  value: _selectedType,
                  decoration: const InputDecoration(labelText: 'ประเภท', border: OutlineInputBorder()),
                  items: ShirtType.values.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(),
                  onChanged: (v) => setState(() => _selectedType = v),
                  validator: (v) => v == null ? 'กรุณาเลือก' : null,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<ShirtSize>(
                  value: _selectedSize,
                  decoration: const InputDecoration(labelText: 'ไซส์', border: OutlineInputBorder()),
                  items: ShirtSize.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name.toUpperCase()))).toList(),
                  onChanged: (v) => setState(() => _selectedSize = v),
                  validator: (v) => v == null ? 'กรุณาเลือก' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _chestSizeController,
                  decoration: const InputDecoration(labelText: 'ขนาดรอบอก (นิ้ว)', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty || double.tryParse(v) == null ? 'กรุณากรอกตัวเลข' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(labelText: 'ราคา (บาท)', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty || int.tryParse(v) == null ? 'กรุณากรอกตัวเลข' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _storeNameController,
                  decoration: const InputDecoration(labelText: 'ชื่อร้าน', border: OutlineInputBorder()),
                  validator: (v) => v!.isEmpty ? 'กรุณาใส่ชื่อร้าน' : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text("เพิ่มข้อมูล"),
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}