
import 'package:flutter/material.dart';
import '../models/shirt_model.dart';
import 'detail_screen.dart';
import 'insert_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Shirt> shirts = [];

  @override
  void initState() {
    super.initState();
    shirts.addAll(initialShirts);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text("CET STORE 126"), // <--- แก้ XXX
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: shirts.length,
        itemBuilder: (context, index) {
          final shirt = shirts[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(shirt: shirt)));
            },
            child: Card(
              color: Colors.purple.shade50,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(shirt.imagePath, width: 70, height: 70, fit: BoxFit.cover),
                ),
                title: Text(shirt.brand.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("ประเภท: ${shirt.type.name}\nราคา: ${shirt.price} บาท"),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newShirt = await Navigator.push<Shirt>(context, MaterialPageRoute(builder: (context) => const InsertScreen()));
          if (newShirt != null && mounted) {
            setState(() {
              shirts.add(newShirt);
            });
          }
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.purple.shade300,
      ),
    );
  }
}