// === ไฟล์ lib/screens/order_screen.dart ===

import 'package:flutter/material.dart';
import '../models/drug.dart';
import 'adddrugform.dart'; // import หน้าฟอร์ม

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});
  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: drugCatalog.length,
        itemBuilder: (BuildContext context, int index) {
          final drug = drugCatalog[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: Image.asset(
                drug.drugImage.image,
                width: 70, height: 70, fit: BoxFit.contain, // ใช้ contain ให้เห็นรูปเต็ม
              ),
              title: Text(drug.tradeName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text(
                '${drug.genericName}\nราคา: ${drug.price} บาท',
              ),
              trailing: Chip(
                label: Text(drug.drugType.name),
                backgroundColor: Colors.green.shade100,
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddDrugForm()),
          );
          if (result == true) {
            setState(() {});
          }
        },
        icon: const Icon(Icons.add),
        label: const Text("เพิ่มยาใหม่"),
        backgroundColor: Colors.green,
      ),
    );
  }
}