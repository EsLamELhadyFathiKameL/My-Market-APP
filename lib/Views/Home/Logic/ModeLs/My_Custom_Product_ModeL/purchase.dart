import 'package:equatable/equatable.dart';

class Purchase extends Equatable {
  final String? id;
  final String? forUser;
  final bool? isBought;
  final DateTime? createdAt;
  final String? forProduct;

  const Purchase({
    this.id,
    this.forUser,
    this.isBought,
    this.createdAt,
    this.forProduct,
  });

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
    id: json['ID'] as String?,
    forUser: json['For_User'] as String?,
    isBought: json['Is_Bought'] as bool?,
    createdAt:
        json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
    forProduct: json['For_Product'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'ID': id,
    'For_User': forUser,
    'Is_Bought': isBought,
    'created_at': createdAt?.toIso8601String(),
    'For_Product': forProduct,
  };

  @override
  List<Object?> get props {
    return [id, forUser, isBought, createdAt, forProduct];
  }
}
