import 'package:hive/hive.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';

abstract interface class IBasketRepository {
  List<BasketItem> getItems();

  Future<void> addItem(BasketItem item);

  Future<void> removeItem(int id);

  Future<void> clear();
}

class BasketRepositoryImpl implements IBasketRepository {
  BasketRepositoryImpl({required Box<BasketItem> box}) : _box = box;

  final Box<BasketItem> _box;

  @override
  List<BasketItem> getItems() => _box.values.toList();

  @override
  Future<void> addItem(BasketItem item) async {
    if (_box.containsKey(item.id)) {
      final existing = _box.get(item.id)!;
      final updated = existing.copyWith(quantity: existing.quantity + 1);
      await _box.put(item.id, updated);
    } else {
      await _box.put(item.id, item);
    }
  }

  @override
  Future<void> removeItem(int id) async {
    if (!_box.containsKey(id)) return;

    final existing = _box.get(id)!;

    if (existing.quantity > 1) {
      await _box.put(id, existing.copyWith(quantity: existing.quantity - 1));
    } else {
      await _box.delete(id);
    }
  }

  @override
  Future<void> clear() async => _box.clear();
}
