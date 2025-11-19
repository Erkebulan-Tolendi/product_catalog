part of 'basket_bloc.dart';


sealed class BasketState {
  const BasketState();
}

final class BasketStateInitial extends BasketState {
  const BasketStateInitial();
}

final class BasketStateLoading extends BasketState {
  const BasketStateLoading();
}

final class BasketStateLoaded extends BasketState {

  final List<BasketItem> allProducts;

  const BasketStateLoaded({
    required this.allProducts,
  });

  BasketStateLoaded copyWith({
    List<BasketItem>? allProducts,
  }) {
    return BasketStateLoaded(
      allProducts: allProducts ?? this.allProducts,
    );
  }
}

final class BasketStateError extends BasketState {
  final String message;
  const BasketStateError({required this.message});
}
