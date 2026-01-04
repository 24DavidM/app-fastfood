import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final String? id;
  final String userId;
  final double total;
  final String status; // pending, preparing, ready, delivered, cancelled
  final String? deliveryType; // pickup, delivery
  final String? notes;
  final DateTime? createdAt;

  const OrderEntity({
    this.id,
    required this.userId,
    required this.total,
    this.status = 'pending',
    this.deliveryType,
    this.notes,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    total,
    status,
    deliveryType,
    notes,
    createdAt,
  ];

  String get statusText {
    switch (status) {
      case 'pending':
        return 'Pendiente';
      case 'preparing':
        return 'Preparando';
      case 'ready':
        return 'Listo';
      case 'delivered':
        return 'Entregado';
      case 'cancelled':
        return 'Cancelado';
      default:
        return 'Desconocido';
    }
  }
}
