import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/repository.dart';

part 'add_product_event.dart';
part 'add_product_state.dart';

@injectable
class AddProductBloc extends Bloc<AddProductEvent, AddProductState> {
  final VendorRepository _repository;

  AddProductBloc(this._repository) : super(AddProductInitial()) {
    on<AddProductSubmitted>(_onAddProductSubmitted);
  }

  Future<void> _onAddProductSubmitted(
    AddProductSubmitted event,
    Emitter<AddProductState> emit,
  ) async {
    emit(AddProductLoading());
    final result = await _repository.createProduct(event.request);
    result.fold(
      (error) => emit(AddProductError(error)),
      (product) => emit(AddProductSuccess()),
    );
  }
}
