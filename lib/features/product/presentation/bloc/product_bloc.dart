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
    final currentState = state;
    List<ProductResponse> currentProducts = [];
    
    if (event.page > 1 && currentState is ProductLoaded) {
      currentProducts = currentState.products;
    } else {
      emit(ProductLoading());
    }

    final result = await _repository.getProducts(page: event.page, size: event.size, vendorId: event.vendorId, name: event.name);
    
    result.fold(
      (error) => emit(ProductError(error)),
      (products) {
        if (event.page > 1) {
          emit(ProductLoaded(currentProducts + products));
        } else {
          emit(ProductLoaded(products));
        }
      },
    );
  }
}
