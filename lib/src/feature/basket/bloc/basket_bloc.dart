import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_catalog/src/feature/basket/data/basket_repository.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';

part 'basket_event.dart';
part 'basket_state.dart';

class BasketBloc extends Bloc<BasketEvent, BasketState> {
  BasketBloc({required IBasketRepository repository}) : _repository = repository, super(const BasketStateInitial()) {
    on<BasketLoad>(_onLoad);
    on<BasketAddProduct>(_onAdd);
    on<BasketRemoveProduct>(_onRemove);
  }

  final IBasketRepository _repository;

  void _onLoad(BasketLoad event, Emitter<BasketState> emit) {
    emit(BasketStateLoaded(allProducts: _repository.getItems()));
  }

  Future<void> _onAdd(BasketAddProduct event, Emitter<BasketState> emit) async {
    await _repository.addItem(event.product);
    emit(BasketStateLoaded(allProducts: _repository.getItems()));
  }

  Future<void> _onRemove(BasketRemoveProduct event, Emitter<BasketState> emit) async {
    await _repository.removeItem(event.productId);
    emit(BasketStateLoaded(allProducts: _repository.getItems()));
  }
}
