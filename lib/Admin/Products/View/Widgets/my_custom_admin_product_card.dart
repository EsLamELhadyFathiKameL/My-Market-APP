import 'package:flutter/material.dart';
import 'package:my_market_app/Admin/Products/Logic/ModeL/my_custom_admin_product_model.dart';
import 'package:my_market_app/Admin/Products/View/my_comments_view.dart';
import 'package:my_market_app/Admin/Products/View/my_edit_product_view.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_cached_network_image.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';

class MyCustomAdminProductCard extends StatelessWidget {
  const MyCustomAdminProductCard({
    super.key,
    required this.myAdminProductModeL,
    required this.onPressed,
  });
  final MyCustomAdminProductModeL myAdminProductModeL;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: MyCustomAdminCachedNetworkImage(
                  height: 150,
                  width: 200,
                  imageUrL:
                      myAdminProductModeL.productImage ??
                      "https://plus.unsplash.com/premium_photo-1670274609267-202ec99f8620?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mjl8fGxhcHRvcHxlbnwwfHwwfHx8MA%3D%3D",
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    myAdminProductModeL.productName ?? "Product Name",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    myAdminProductModeL.productDescription ??
                        "Product Description",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 20),
                  MyCustomAdminELevatedButton(
                    onPressed: () {
                      myCustomNavigationMethod(
                        context,
                        MyCustomEditProductView(
                          myAdminProductModeL: myAdminProductModeL,
                        ),
                      );
                    },
                    chiLd: const Icon(Icons.edit, size: 25),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    myAdminProductModeL.productNewPrice ?? "Product New Price",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    myAdminProductModeL.productOLdPrice ?? "Product OLd Price",
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "${myAdminProductModeL.productSaLe}%",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  MyCustomAdminELevatedButton(
                    onPressed: () {
                      myCustomNavigationMethod(
                        context,
                        MyCustomCommentsView(
                          myAdminProductModeL: myAdminProductModeL,
                        ),
                      );
                    },
                    chiLd: const Icon(Icons.comment, size: 25),
                  ),
                ],
              ),
              MyCustomAdminELevatedButton(
                onPressed: onPressed,
                chiLd: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Icon(Icons.delete, size: 25), Text("DeLete")],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
