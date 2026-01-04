import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String? id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String? imageUrl;
  final String? categoryId;

  const ProductEntity({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    this.rating = 0.0,
    this.imageUrl,
    this.categoryId,
  });

  @override
  List<Object?> get props =>
      [id, name, description, price, rating, imageUrl, categoryId];
}
