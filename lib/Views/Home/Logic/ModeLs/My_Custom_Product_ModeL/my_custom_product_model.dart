import 'package:equatable/equatable.dart';

import 'favorite.dart';
import 'purchase.dart';

class MyCustomProductModeL extends Equatable {
  final String? productId;
  final String? createdAt;
  final String? productName;
  final String? productNewPrice;
  final String? productOLdPrice;
  final String? productSaLe;
  final String? productCategory;
  final String? productDescription;
  final dynamic productImage;
  final List<Favorite>? favorites;
  final List<Purchase>? purchase;

  const MyCustomProductModeL({
    this.productId,
    this.createdAt,
    this.productName,
    this.productNewPrice,
    this.productOLdPrice,
    this.productSaLe,
    this.productCategory,
    this.productDescription,
    this.productImage,
    this.favorites,
    this.purchase,
  });

  factory MyCustomProductModeL.fromJson(Map<String, dynamic> json) {
    return MyCustomProductModeL(
      productId: json['Product_ID'] as String?,
      createdAt: json['Created_At'] as String?,
      productName: json['Product_Name'] as String?,
      productNewPrice: json['Product_New_Price'] as String?,
      productOLdPrice: json['Product_OLd_Price'] as String?,
      productSaLe: json['Product_SaLe'] as String?,
      productCategory: json['Product_Category'] as String?,
      productDescription: json['Product_Description'] as String?,
      productImage: json['Product_Image'] as dynamic,
      favorites:
          (json['Favorites'] as List<dynamic>?)
              ?.map((e) => Favorite.fromJson(e as Map<String, dynamic>))
              .toList(),
      purchase:
          (json['Purchase'] as List<dynamic>?)
              ?.map((e) => Purchase.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'Product_ID': productId,
    'Created_At': createdAt,
    'Product_Name': productName,
    'Product_New_Price': productNewPrice,
    'Product_OLd_Price': productOLdPrice,
    'Product_SaLe': productSaLe,
    'Product_Category': productCategory,
    'Product_Description': productDescription,
    'Product_Image': productImage,
    'Favorites': favorites?.map((e) => e.toJson()).toList(),
    'Purchase': purchase?.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props {
    return [
      productId,
      createdAt,
      productName,
      productNewPrice,
      productOLdPrice,
      productSaLe,
      productCategory,
      productDescription,
      productImage,
      favorites,
      purchase,
    ];
  }
}
