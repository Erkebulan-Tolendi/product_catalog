import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_item.freezed.dart';
part 'basket_item.g.dart';

@freezed
@HiveType(typeId: 1)
class BasketItem with _$BasketItem {
  const factory BasketItem({
    @HiveField(0) required int id,
    @HiveField(1) required String title,
    @HiveField(2) required double price,
    @HiveField(3) required int quantity,
    @HiveField(4) required String description,
    @HiveField(5) required String category,
    @HiveField(6) required String image,
    @HiveField(7) required double ratingRate,
    @HiveField(8) required int ratingCount,
  }) = _BasketItem;
}
