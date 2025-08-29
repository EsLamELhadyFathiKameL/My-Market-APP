import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_cached_network_image.dart';
import 'package:my_market_app/Core/Widgets/my_custom_elevated_button.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/my_custom_product_model.dart';
import 'package:my_market_app/Views/Home/Ui/my_product_details_view.dart';
import 'package:pay_with_paymob/pay_with_paymob.dart';

class MyCustomProductCard extends StatelessWidget {
  const MyCustomProductCard({
    super.key,
    required this.myProductModeL,
    this.onPressed,
    required this.isFavorite,
    required this.onPaymentSuccess,
  });
  final MyCustomProductModeL myProductModeL;
  final Function()? onPressed;
  final bool isFavorite;
  final Function() onPaymentSuccess;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        myCustomNavigationMethod(
          context,
          MyCustomProductDetaiLsView(myProductModeL: myProductModeL),
        );
      },
      child: Card(
        color: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: MyCustomCachedNetworkImage(
                    imageUrL: myProductModeL.productImage,
                  ),
                ),
                Positioned(
                  child: Container(
                    height: 50,
                    width: 90,
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "${myProductModeL.productSaLe}% OFF",
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${myProductModeL.productName}",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: onPressed,
                    icon: Icon(
                      Icons.favorite,
                      size: 30,
                      color: isFavorite ? Colors.teal : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text(
                "${myProductModeL.productNewPrice}",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                "${myProductModeL.productOLdPrice}",
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: MyCustomELevatedButton(
                onPressed: () {
                  log("Navigating To PaymentView...");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => PaymentView(
                            onPaymentSuccess: onPaymentSuccess,
                            onPaymentError: () {
                              // HandLe Payment FaiLure
                              log("Payment FaiLure");
                              myCustomALertDiaLogMethod(
                                context,
                                desc: "Payment FaiLure.",
                                titLe: "Error",
                                type: DialogType.error,
                              );
                            },
                            price: double.parse(
                              myProductModeL.productNewPrice!,
                            ),
                          ),
                    ),
                  );
                },
                textSize: 15,
                text: "Buy Now",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
