// === ไฟล์ lib/screens/add_drug_form.dart ===

import 'package:flutter/material.dart';
import '../models/drug.dart';

class AddDrugForm extends StatefulWidget {
  const AddDrugForm({super.key});
  @override
  State<AddDrugForm> createState() => _AddDrugFormState();
}

class _AddDrugFormState extends State<AddDrugForm> {
  final _formKey = GlobalKey<FormState>();
  String _tradeName = '';
  String _genericName = '';
  int _price = 0;
  DrugType _drugType = DrugType.pill;
  DrugImage _drugImage = DrugImage.paracetamol;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มรายการยาใหม่"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ชื่อการค้า (Trade Name)'),
                  validator: (value) => value == null || value.isEmpty ? 'กรุณาป้อนชื่อการค้า' : null,
                  onSaved: (value) => _tradeName = value!,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ชื่อสามัญทางยา (Generic Name)'),
                  validator: (value) => value == null || value.isEmpty ? 'กรุณาป้อนชื่อสามัญ' : null,
                  onSaved: (value) => _genericName = value!,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ราคา'),
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty || int.tryParse(value) == null ? 'กรุณาป้อนราคาเป็นตัวเลข' : null,
                  onSaved: (value) => _price = int.parse(value!),
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<DrugType>(
                  value: _drugType,
                  decoration: const InputDecoration(labelText: 'ประเภทยา'),
                  items: DrugType.values.map((type) => DropdownMenuItem(value: type, child: Text(type.name))).toList(),
                  onChanged: (value) => setState(() => _drugType = value!),
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<DrugImage>(
                  value: _drugImage,
                  decoration: const InputDecoration(labelText: 'เลือกรูปภาพ'),
                  items: DrugImage.values.map((pic) => DropdownMenuItem(value: pic, child: Text(pic.name))).toList(),
                  onChanged: (value) => setState(() => _drugImage = value!),
                ),
                const SizedBox(height: 30),
                FilledButton.icon(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      final newDrug = Drug(
                        tradeName: _tradeName,
                        genericName: _genericName,
                        price: _price,
                        drugType: _drugType,
                        drugImage: _drugImage,
                      );
                      drugCatalog.add(newDrug);
                      Navigator.pop(context, true);
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text("บันทึกข้อมูล"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}