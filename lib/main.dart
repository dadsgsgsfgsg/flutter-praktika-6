import 'package:flutter/material.dart';

void main() {
  runApp(const ProductApp());
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Карточка товара',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFEFEBE9)),
      ),
      home: const ProductScreen(),
    );
  }
}

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: const ProductCard(),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 300),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFFD7CCC8),
        border: Border.all(
          color: const Color(0xFFBCAAA4),
          width: 7,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'iPhone 4',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF000000),
            ),
          ),
          const SizedBox(height: 12),

          Image.asset(
            'assets/images/123456.jpg',
            height: 200,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(12.0),
            color: Colors.white.withValues(alpha: 0.3),
            child: const Text(
              'Cенсорный смартфон, разработанный корпорацией Apple. Он имеет процессор'
                  'Apple A4, 512 МБ eDRAM, 3,5-дюймовый ЖК-дисплей с разрешением'
                  '960×640 пикселей и поддержку FaceTime.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: const Color(0xFF1C1B1F),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              const Expanded(
                child: SizedBox(),
              ),
              const Text(
                '5765 ₽',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF66BB6A),
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: const Text(
                    '5.0 ★',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color(0xFFF9A825),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}