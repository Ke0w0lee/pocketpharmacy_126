// === ไฟล์ lib/models/shirt_model.dart ===

enum Brand { adidas, nike, polo }
enum ShirtType { polo, shortSleeve, longSleeve }
enum ShirtSize { s, m, l, xl, xxl }

class Shirt {
  String imagePath;
  String imagePathBack;
  Brand brand;
  ShirtType type;
  ShirtSize size;
  double chestSize;
  int price;
  String storeName;

  Shirt({
    required this.imagePath,
    required this.imagePathBack,
    required this.brand,
    required this.type,
    required this.size,
    required this.chestSize,
    required this.price,
    required this.storeName,
  });
}

// --- แก้ไข List ข้อมูลเริ่มต้นที่นี่ ---
List<Shirt> initialShirts = [
  // Polo 1
  Shirt(
    imagePath: 'assets/images/Polo_1_A.png',
    imagePathBack: 'assets/images/Polo_1_B.png',
    brand: Brand.polo,
    type: ShirtType.polo,
    size: ShirtSize.m,
    chestSize: 40.0,
    price: 890,
    storeName: "Polo Shop",
  ),
  // Nike
  Shirt(
    imagePath: 'assets/images/Nike_Shirt_A.png',
    imagePathBack: 'assets/images/Nike_Shirt_B.png',
    brand: Brand.nike,
    type: ShirtType.shortSleeve,
    size: ShirtSize.l,
    chestSize: 42.0,
    price: 1200,
    storeName: "Nike Store",
  ),
  // Adidas
  Shirt(
    imagePath: 'assets/images/Adidas_Shirt_A.png',
    imagePathBack: 'assets/images/Adidas_Shirt_B.png',
    brand: Brand.adidas,
    type: ShirtType.longSleeve,
    size: ShirtSize.xl,
    chestSize: 44.0,
    price: 1500,
    storeName: "Adidas Original",
  ),
  // Polo 2
  Shirt(
    imagePath: 'assets/images/Polo_2_A.png',
    imagePathBack: 'assets/images/Polo_2_B.png',
    brand: Brand.polo,
    type: ShirtType.polo,
    size: ShirtSize.s,
    chestSize: 38.0,
    price: 850,
    storeName: "Polo Shop",
  ),
  // Adidas (อีกตัว)
  Shirt(
    imagePath: 'assets/images/Adidas_Shirt_A.png',
    imagePathBack: 'assets/images/Adidas_Shirt_B.png',
    brand: Brand.adidas,
    type: ShirtType.shortSleeve,
    size: ShirtSize.m,
    chestSize: 40.0,
    price: 1100,
    storeName: "Adidas Original",
  ),
  // Nike (อีกตัว)
  Shirt(
    imagePath: 'assets/images/Nike_Shirt_A.png',
    imagePathBack: 'assets/images/Nike_Shirt_B.png',
    brand: Brand.nike,
    type: ShirtType.longSleeve,
    size: ShirtSize.xxl,
    chestSize: 46.0,
    price: 1800,
    storeName: "Nike Store",
  ),
  // Polo 1 (อีกตัว)
  Shirt(
    imagePath: 'assets/images/Polo_1_A.png',
    imagePathBack: 'assets/images/Polo_1_B.png',
    brand: Brand.polo,
    type: ShirtType.polo,
    size: ShirtSize.l,
    chestSize: 42.0,
    price: 920,
    storeName: "Polo Shop",
  ),
  // Polo 2 (อีกตัว)
  Shirt(
    imagePath: 'assets/images/Polo_2_A.png',
    imagePathBack: 'assets/images/Polo_2_B.png',
    brand: Brand.polo,
    type: ShirtType.shortSleeve,
    size: ShirtSize.xl,
    chestSize: 44.0,
    price: 1350,
    storeName: "Polo Shop",
  ),
];
// ------------------------------------