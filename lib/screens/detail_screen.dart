import 'package:flutter/material.dart';
import '../models/shirt_model.dart';

class DetailScreen extends StatelessWidget {
  final Shirt shirt;
  const DetailScreen({super.key, required this.shirt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shirt.brand.name.toUpperCase())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildImageCard("ด้านหน้า", shirt.imagePath),
                _buildImageCard("ด้านหลัง", shirt.imagePathBack),
              ],
            ),
            const Divider(height: 30),
            _buildInfoRow("แบรนด์:", shirt.brand.name),
            _buildInfoRow("ประเภท:", shirt.type.name),
            _buildInfoRow("ไซส์:", shirt.size.name.toUpperCase()),
            _buildInfoRow("รอบอก:", "${shirt.chestSize} นิ้ว"),
            _buildInfoRow("ราคา:", "${shirt.price} บาท"),
            _buildInfoRow("ร้านค้า:", shirt.storeName),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(String title, String imagePath) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        const SizedBox(height: 8),
        Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Image.asset(imagePath, height: 150, fit: BoxFit.contain),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}