import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/create_product_usecase.dart';
import '../../domain/usecases/update_product_usecase.dart';
import '../../domain/usecases/delete_product_usecase.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProducts;
  final CreateProductUseCase createProduct;
  final UpdateProductUseCase updateProduct;
  final DeleteProductUseCase deleteProduct;

  ProductBloc({
    required this.getProducts,
    required this.createProduct,
    required this.updateProduct,
    required this.deleteProduct,
  }) : super(ProductInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<CreateProductEvent>(_onCreateProduct);
    on<UpdateProductEvent>(_onUpdateProduct);
    on<DeleteProductEvent>(_onDeleteProduct);
  }

  Future<void> _onLoadProducts(
      LoadProductsEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final result = await getProducts();

    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (products) => emit(ProductsLoaded(products)),
    );
  }

  Future<void> _onCreateProduct(
      CreateProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final result = await createProduct(event.product);

    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (product) {
        emit(const ProductOperationSuccess('Producto creado exitosamente'));
        add(LoadProductsEvent());
      },
    );
  }

  Future<void> _onUpdateProduct(
      UpdateProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final result = await updateProduct(event.product);

    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (product) {
        emit(
            const ProductOperationSuccess('Producto actualizado exitosamente'));
        add(LoadProductsEvent());
      },
    );
  }

  Future<void> _onDeleteProduct(
      DeleteProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final result = await deleteProduct(event.id);

    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (_) {
        emit(const ProductOperationSuccess('Producto eliminado exitosamente'));
        add(LoadProductsEvent());
      },
    );
  }
}
