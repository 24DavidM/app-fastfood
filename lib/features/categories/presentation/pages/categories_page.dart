import 'package:flutter/material.dart';
import '../../../crud/presentation/pages/product_list_page.dart';

/// Pantalla de Categorías
/// Widgets usados: Scaffold, AppBar, GridView, Container, Column,
/// Center, Padding, Icon, Text, InkWell
class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      CategoryItem(
        name: 'Hamburguesas',
        icon: Icons.lunch_dining,
        color: Colors.orange,
        count: 12,
      ),
      CategoryItem(
        name: 'Pizzas',
        icon: Icons.local_pizza,
        color: Colors.red,
        count: 8,
      ),
      CategoryItem(
        name: 'Hot Dogs',
        icon: Icons.fastfood,
        color: Colors.amber,
        count: 6,
      ),
      CategoryItem(
        name: 'Tacos',
        icon: Icons.dining,
        color: Colors.green,
        count: 10,
      ),
      CategoryItem(
        name: 'Bebidas',
        icon: Icons.local_drink,
        color: Colors.blue,
        count: 15,
      ),
      CategoryItem(
        name: 'Postres',
        icon: Icons.cake,
        color: Colors.pink,
        count: 7,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categorías'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¿Qué se te antoja hoy?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Explora nuestras categorías',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            // Widget #11: GridView
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return _buildCategoryCard(context, categories[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, CategoryItem category) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProductListPage()),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [category.color.withOpacity(0.8), category.color],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: category.color.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Badge con cantidad
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${category.count}',
                  style: TextStyle(
                    color: category.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            // Contenido principal
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(category.icon, size: 60, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    category.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItem {
  final String name;
  final IconData icon;
  final Color color;
  final int count;

  CategoryItem({
    required this.name,
    required this.icon,
    required this.color,
    required this.count,
  });
}
