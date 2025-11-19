part of 'basket_bloc.dart';

sealed 
 class BasketEvent extends Equatable {
  @override
  List<Object?> get props => [];


}

class BasketLoad extends BasketEvent {}

class BasketAddProduct extends BasketEvent {
  final BasketItem product;
  BasketAddProduct(this.product);
}

class BasketRemoveProduct extends BasketEvent {
  final int productId;
  BasketRemoveProduct(this.productId);
}
