import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
sealed class ProductDTO with _$ProductDTO {
  const factory ProductDTO({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
    RatingDTO? rating,
  }) = _ProductDTO;

  factory ProductDTO.fromJson(Map<String, dynamic> json) => _$ProductDTOFromJson(json);
}

@freezed
sealed class RatingDTO with _$RatingDTO {
  const factory RatingDTO({double? rate, int? count}) = _RatingDTO;

  factory RatingDTO.fromJson(Map<String, dynamic> json) => _$RatingDTOFromJson(json);
}
