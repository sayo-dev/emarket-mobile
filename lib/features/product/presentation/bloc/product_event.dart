part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class ProductListRequested extends ProductEvent {
  final int page;
  final int size;
  final String? vendorId;
  final String? name;

  const ProductListRequested({this.page = 1, this.size = 10, this.vendorId, this.name});

  @override
  List<Object?> get props => [page, size, vendorId, name];
}
