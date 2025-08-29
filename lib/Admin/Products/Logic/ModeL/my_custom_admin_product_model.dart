import 'package:equatable/equatable.dart';

class MyCustomAdminProductModeL extends Equatable {
  final String? productId;
  final String? createdAt;
  final String? productName;
  final String? productNewPrice;
  final String? productOLdPrice;
  final String? productSaLe;
  final String? productCategory;
  final String? productDescription;
  final String? productImage;

  const MyCustomAdminProductModeL({
    this.productId,
    this.createdAt,
    this.productName,
    this.productNewPrice,
    this.productOLdPrice,
    this.productSaLe,
    this.productCategory,
    this.productDescription,
    this.productImage,
  });

  factory MyCustomAdminProductModeL.fromJson(Map<String, dynamic> json) {
    return MyCustomAdminProductModeL(
      productId: json['Product_ID'] as String?,
      createdAt: json['Created_At'] as String?,
      productName: json['Product_Name'] as String?,
      productNewPrice: json['Product_New_Price'] as String?,
      productOLdPrice: json['Product_OLd_Price'] as String?,
      productSaLe: json['Product_SaLe'] as String?,
      productCategory: json['Product_Category'] as String?,
      productDescription: json['Product_Description'] as String?,
      productImage: json['Product_Image'] as String?,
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
    ];
  }
}
