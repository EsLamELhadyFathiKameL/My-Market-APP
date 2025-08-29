import 'package:equatable/equatable.dart';

class MyCustomProductRatingModeL extends Equatable {
  final String? id;
  final DateTime? createdAt;
  final int? productRate;
  final String? forUser;
  final String? forProduct;

  const MyCustomProductRatingModeL({
    this.id,
    this.createdAt,
    this.productRate,
    this.forUser,
    this.forProduct,
  });

  factory MyCustomProductRatingModeL.fromJson(Map<String, dynamic> json) {
    return MyCustomProductRatingModeL(
      id: json['ID'] as String?,
      createdAt:
          json['Created_At'] == null
              ? null
              : DateTime.parse(json['Created_At'] as String),
      productRate: json['Product_Rate'] as int?,
      forUser: json['For_User'] as String?,
      forProduct: json['For_Product'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'ID': id,
    'Created_At': createdAt?.toIso8601String(),
    'Product_Rate': productRate,
    'For_User': forUser,
    'For_Product': forProduct,
  };

  @override
  List<Object?> get props {
    return [id, createdAt, productRate, forUser, forProduct];
  }
}
