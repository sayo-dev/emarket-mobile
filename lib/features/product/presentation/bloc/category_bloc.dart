import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/repository.dart';

part 'category_event.dart';
part 'category_state.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ProductRepository _repository;

  CategoryBloc(this._repository) : super(CategoryInitial()) {
    on<CategoryRequested>(_onCategoryRequested);
  }

  Future<void> _onCategoryRequested(
    CategoryRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    final result = await _repository.getCategories();
    result.fold(
      (error) => emit(CategoryError(error)),
      (categories) => emit(CategoryLoaded(categories)),
    );
  }
}
