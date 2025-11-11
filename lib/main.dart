import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipePage(),
    );
  }
}

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 247, 245),
      appBar: AppBar(
        title: const Text(
          'Menú Postres',
          style: TextStyle(
            fontSize: 20,
            color: Color.fromARGB(255, 255, 255, 255),
            fontFamily: 'Georgia',
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 52, 111, 108),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📸 Imagen de la receta
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/image/reseta.jpg',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // 🧁 Título
            const Text(
              'Flan de Queso',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
                color: Color.fromARGB(255, 52, 111, 108),
              ),
            ),
            const SizedBox(height: 10),

            // 📝 Descripción
            const Text(
              'Un postre cremoso y dulce hecho con queso crema, huevos y leche condensada, con caramelo en la parte superior.',
              style: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(222, 0, 0, 0),
                fontFamily: 'Georgia',
              ),
            ),
            const SizedBox(height: 20),

            // ⭐ Estrellas y reseñas
            Row(
              children: [
                const Icon(Icons.star, color: Color.fromARGB(255, 239, 216, 62), size: 20),
                const Icon(Icons.star, color: Color.fromARGB(255, 239, 216, 62), size: 20),
                const Icon(Icons.star, color: Color.fromARGB(255, 239, 216, 62), size: 20),
                const Icon(Icons.star, color: Color.fromARGB(255, 239, 216, 62), size: 20),
                const Icon(Icons.star_half, color: Color.fromARGB(255, 239, 216, 62), size: 20),
                const SizedBox(width: 8),
                const Text(
                  '240 Reviews',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color.fromARGB(198, 204, 110, 110),
                    fontFamily: 'Georgia',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // ⏰ Info de preparación
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                InfoItem(icon: Icons.kitchen, label: 'PREP', value: '20 min'),
                InfoItem(icon: Icons.timer, label: 'COOK', value: '45 min'),
                InfoItem(icon: Icons.restaurant, label: 'FEEDS', value: '6-8'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color.fromARGB(255, 52, 111, 108)),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Georgia',
            color: Colors.black54,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontFamily: 'Georgia'),
        ),
      ],
    );
  }
}
