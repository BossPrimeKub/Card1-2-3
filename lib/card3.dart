import 'package:flutter/material.dart';
import 'package:fooderlich/fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints.expand(
          width: 350,
          height: 450,
        ),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/carrot.jpg'), // ✅ พื้นหลัง
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Stack(
          children: [
            /// 🔹 Title
            Text(
              'Recipe Trends',
              style: FooderlichTheme.darkTextTheme.titleLarge,
            ),

            /// 🔹 Chips
            Positioned(
              top: 60,
              left: 0,
              right: 0,
              child: Wrap(
                alignment: WrapAlignment.start, // ชิดซ้าย
                spacing: 12, // ระยะห่างแนวนอน
                runSpacing: 12, // ระยะห่างแนวตั้ง
                children: const [
                  Chip(label: Text('Healthy')),
                  Chip(label: Text('Vegan')),
                  Chip(label: Text('Carrots')),
                  Chip(label: Text('Greens')),
                  Chip(label: Text('Wheat')),
                  Chip(label: Text('Pescetarian')),
                  Chip(label: Text('Mint')),
                  Chip(label: Text('Lemongrass')),
                  Chip(label: Text('Salad')),
                  Chip(label: Text('Water')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
