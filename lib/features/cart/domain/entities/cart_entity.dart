import 'package:equatable/equatable.dart';
import '../../../crud/domain/entities/product_entity.dart';

class CartItem extends Equatable {
  final ProductEntity product;
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  CartItem copyWith({ProductEntity? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  double get total => product.price * quantity;

  @override
  List<Object?> get props => [product, quantity];
}

class Cart extends Equatable {
  final List<CartItem> items;

  const Cart({this.items = const []});

  double get total => items.fold(0, (sum, item) => sum + item.total);

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  Cart addItem(ProductEntity product) {
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      final updatedItems = List<CartItem>.from(items);
      updatedItems[index] = items[index].copyWith(
        quantity: items[index].quantity + 1,
      );
      return Cart(items: updatedItems);
    } else {
      return Cart(
        items: [
          ...items,
          CartItem(product: product, quantity: 1),
        ],
      );
    }
  }

  Cart removeItem(String productId) {
    return Cart(
      items: items.where((item) => item.product.id != productId).toList(),
    );
  }

  Cart updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      return removeItem(productId);
    }

    final updatedItems = items.map((item) {
      if (item.product.id == productId) {
        return item.copyWith(quantity: quantity);
      }
      return item;
    }).toList();

    return Cart(items: updatedItems);
  }

  Cart clear() {
    return const Cart(items: []);
  }

  @override
  List<Object?> get props => [items];
}
