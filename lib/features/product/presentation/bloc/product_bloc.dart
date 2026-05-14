import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/product_response.dart';
import '../../data/repository.dart';

part 'product_event.dart';
part 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _repository;

  ProductBloc(this._repository) : super(ProductInitial()) {
    on<ProductListRequested>(_onProductListRequested);
  }

  Future<void> _onProductListRequested(
    ProductListRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final result = await _repository.getProducts(page: event.page, size: event.size, vendorId: event.vendorId);
    result.fold(
      (error) => emit(ProductError(error)),
      (products) => emit(ProductLoaded(products)),
    );
  }
}
