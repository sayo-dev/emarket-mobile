part of 'add_product_bloc.dart';

abstract class AddProductEvent extends Equatable {
  const AddProductEvent();

  @override
  List<Object?> get props => [];
}

class AddProductSubmitted extends AddProductEvent {
  final Map<String, dynamic> request;
  const AddProductSubmitted(this.request);

  @override
  List<Object?> get props => [request];
}
