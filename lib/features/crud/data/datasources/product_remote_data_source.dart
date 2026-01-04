import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/supabase_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(String id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final SupabaseClient _client = SupabaseClientHelper.client;

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _client
          .from(ApiConstants.productsTable)
          .select()
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } catch (e) {
      throw ServerException('Error al obtener productos: $e');
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final data = product.toJson();
      data.remove('id'); // Eliminar id para que Supabase lo genere

      final response = await _client
          .from(ApiConstants.productsTable)
          .insert(data)
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException('Error al crear producto: $e');
    }
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    try {
      if (product.id == null) {
        throw ServerException('El producto debe tener un ID para actualizarse');
      }

      final response = await _client
          .from(ApiConstants.productsTable)
          .update(product.toJson())
          .eq('id', product.id!)
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException('Error al actualizar producto: $e');
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      await _client.from(ApiConstants.productsTable).delete().eq('id', id);
    } catch (e) {
      throw ServerException('Error al eliminar producto: $e');
    }
  }
}
