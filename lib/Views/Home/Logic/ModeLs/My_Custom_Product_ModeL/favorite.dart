import 'package:equatable/equatable.dart';

class Favorite extends Equatable {
  final String? forUser;
  final String? createdAt;
  final String? forProduct;
  final bool? isFavorite;
  final String? favoriteProductId;

  const Favorite({
    this.forUser,
    this.createdAt,
    this.forProduct,
    this.isFavorite,
    this.favoriteProductId,
  });

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    forUser: json['For_User'] as String?,
    createdAt: json['Created_At'] as String?,
    forProduct: json['For_Product'] as String?,
    isFavorite: json['Is_Favorite'] as bool?,
    favoriteProductId: json['Favorite_Product_ID'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'For_User': forUser,
    'Created_At': createdAt,
    'For_Product': forProduct,
    'Is_Favorite': isFavorite,
    'Favorite_Product_ID': favoriteProductId,
  };

  @override
  List<Object?> get props {
    return [forUser, createdAt, forProduct, isFavorite, favoriteProductId];
  }
}
