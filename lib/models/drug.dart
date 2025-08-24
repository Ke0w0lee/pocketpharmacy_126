// === ไฟล์ lib/models/drug_model.dart ===

import 'package:flutter/material.dart';

enum DrugType {
  pill(name: "ยาเม็ด", color: Colors.blue),
  capsule(name: "ยาแคปซูล", color: Colors.red),
  liquid(name: "ยาน้ำ", color: Colors.green),
  ointment(name: "ยาทาภายนอก", color: Colors.orange);

  const DrugType({required this.name, required this.color});
  final String name;
  final Color color;
}

// --- แก้ไข Path รูปภาพที่นี่ ---
enum DrugImage {
  paracetamol(name: "พาราเซตามอล", image: "assets/images/pharmacy1.png"),
  amoxicillin(name: "อะม็อกซีซิลลิน", image: "assets/images/pharmacy2.png"),
  coughSyrup(name: "ยาน้ำแก้ไอ", image: "assets/images/pharmacy3.png"),
  ibuprofen(name: "ไอบูโพรเฟน", image: "assets/images/pharmacy4.png"),
  berlinOintment(name: "เบตาดีน", image: "assets/images/pharmacy5.png");

  const DrugImage({required this.name, required this.image});
  final String name;
  final String image;
}
// -----------------------------

class Drug {
  String tradeName;
  String genericName;
  int price;
  DrugType drugType;
  DrugImage drugImage;

  Drug({
    required this.tradeName,
    required this.genericName,
    required this.price,
    required this.drugType,
    required this.drugImage,
  });
}

List<Drug> drugCatalog = [
  Drug(tradeName: "Sara", genericName: "Paracetamol 500mg", price: 15, drugType: DrugType.pill, drugImage: DrugImage.paracetamol),
  Drug(tradeName: "Amklox", genericName: "Amoxicillin 500mg", price: 120, drugType: DrugType.capsule, drugImage: DrugImage.amoxicillin),
  Drug(tradeName: "Bisolvon", genericName: "Cough Syrup 60ml", price: 80, drugType: DrugType.liquid, drugImage: DrugImage.coughSyrup),
];