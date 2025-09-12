import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const Cet126Store());
}

class Cet126Store extends StatelessWidget {
  const Cet126Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cet126Store',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        // fontFamily: GoogleFonts.itim().fontFamily, // <--- 2. ลบบรรทัดนี้
        primarySwatch: Colors.purple,
        appBarTheme: const AppBarTheme( // <--- เพิ่ม const ได้
          backgroundColor: Color.fromRGBO(225, 190, 231, 1), // สีม่วงพาสเทล
          foregroundColor: Colors.black,
          elevation: 0,
          // 3. เปลี่ยนเป็น TextStyle ธรรมดา
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}