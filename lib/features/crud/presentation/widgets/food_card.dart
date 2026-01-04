import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';

/// FoodCard widget que demuestra el uso de múltiples widgets de Flutter:
/// 1. Container - Para el contenedor principal con decoración
/// 2. Stack - Para superponer elementos
/// 3. Padding - Para espaciado interno
/// 4. Row - Para organizar elementos horizontalmente
/// 5. Column - Para organizar elementos verticalmente
/// 6. Expanded/Flexible - Para distribuir el espacio disponible
/// 7. SizedBox - Para crear espacios fijos
/// 8. ElevatedButton - Para el botón de agregar
/// 9. Align/Center - Para alinear widgets
class FoodCard extends StatelessWidget {
  final String name;
  final String price;
  final double rating;
  final ProductEntity? product;
  final VoidCallback? onAddToCart;

  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    this.product,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    // Widget #7: Container con decoración
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // Widget #5: Stack para superponer elementos
      child: Stack(
        children: [
          // Widget #8: Padding para espaciado
          Padding(
            padding: const EdgeInsets.all(12.0),
            // Widget #4: Row para organización horizontal
            child: Row(
              children: [
                // Imagen del producto
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnGCpOwvNaHQ4SHAoCwSNj65F5AlurIZGrBQ&s',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Widget #9: SizedBox para espacio fijo
                const SizedBox(width: 12),
                // Widget #6: Expanded para usar espacio disponible
                Expanded(
                  // Widget #5: Column para organización vertical
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Row para rating
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.green, size: 16),
                          const SizedBox(width: 4),
                          Text(rating.toString()),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                // Widget #6: Flexible para flexibilidad en el espacio
                Flexible(
                  // Widget #8: Center para centrar
                  child: Center(
                    // Widget #8: Align para alinear a la derecha
                    child: Align(
                      alignment: Alignment.centerRight,
                      // Widget #12: ElevatedButton
                      child: ElevatedButton(
                        onPressed: onAddToCart,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(10),
                        ),
                        child: const Icon(Icons.add, size: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
