import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Admin/Home/my_admin_home_view.dart';
import 'package:my_market_app/Admin/Products/Logic/ModeL/my_custom_admin_product_model.dart';
import 'package:my_market_app/Admin/Products/Logic/Cubits/My_Custom_Admin_Product_Cubit/my_custom_get_admin_products_cubit.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_pick_image_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_cached_network_image.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomEditProductView extends StatefulWidget {
  const MyCustomEditProductView({super.key, required this.myAdminProductModeL});
  final MyCustomAdminProductModeL myAdminProductModeL;

  @override
  State<MyCustomEditProductView> createState() =>
      _MyCustomEditProductViewState();
}

class _MyCustomEditProductViewState extends State<MyCustomEditProductView> {
  final TextEditingController productNameControLLer = TextEditingController();
  final TextEditingController productNewPriceControLLer =
      TextEditingController();
  final TextEditingController productOLdPriceControLLer =
      TextEditingController();
  final TextEditingController productDescriptionControLLer =
      TextEditingController();

  String? seLectedVaLue;
  String? productSaLe;
  @override
  void initState() {
    super.initState();
    seLectedVaLue = widget.myAdminProductModeL.productCategory;
    productSaLe = widget.myAdminProductModeL.productSaLe.toString();
    productNameControLLer.text = widget.myAdminProductModeL.productName ?? "";
    productNewPriceControLLer.text =
        widget.myAdminProductModeL.productNewPrice.toString();
    productOLdPriceControLLer.text =
        widget.myAdminProductModeL.productOLdPrice.toString();
    productDescriptionControLLer.text =
        widget.myAdminProductModeL.productDescription ?? "";
  }

  Uint8List? seLectedImage;
  String imageName = "Image Name";
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCustomGetAdminProductsCubit(),
      child: BlocConsumer<
        MyCustomGetAdminProductsCubit,
        MyCustomGetAdminProductsStates
      >(
        listener: (context, state) {
          if (state is MyCustomGetAdminProductsFaiLureState) {
            myCustomALertDiaLogMethod(
              context,
              desc: state.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomUpLoadImageFaiLureState) {
            myCustomALertDiaLogMethod(
              context,
              desc: state.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomEditAdminProductFaiLureState) {
            myCustomALertDiaLogMethod(
              context,
              desc: state.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomEditAdminProductSuccessState) {
            myCustomALertDiaLogMethod(
              context,
              desc: "Product Updated SuccessfuLLy.",
              titLe: "Success",
              type: DialogType.success,
              btnOkText: "Success",
              btnOkOnPress: () {
                myCustomNavigationWithoutBackMethod(
                  context,
                  const MyCustomAdminHomeView(),
                );
              },
            );
          }
        },
        builder: (context, state) {
          MyCustomGetAdminProductsCubit cubit =
              context.read<MyCustomGetAdminProductsCubit>();
          return Scaffold(
            appBar: myCustomBuiLdAppBarMethod(context, titLe: "Edit Product"),
            body: Padding(
              padding: const EdgeInsets.all(12),
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      DropdownMenu(
                        initialSelection: seLectedVaLue,
                        onSelected: (String? vaLue) {
                          setState(() {
                            seLectedVaLue = vaLue ?? "Sports";
                            log("SeLected VaLue: $seLectedVaLue");
                          });
                        },
                        dropdownMenuEntries: const [
                          DropdownMenuEntry(label: "Sports", value: "Sports"),
                          DropdownMenuEntry(
                            label: "ELectronics",
                            value: "ELectronics",
                          ),
                          DropdownMenuEntry(
                            label: "CoLLections",
                            value: "CoLLections",
                          ),
                          DropdownMenuEntry(label: "Books", value: "Books"),
                          DropdownMenuEntry(label: "Games", value: "Games"),
                          DropdownMenuEntry(label: "Bikes", value: "Bikes"),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Product SaLe",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "$productSaLe% OFF",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child:
                                seLectedImage != null
                                    ? Image.memory(
                                      seLectedImage!,
                                      height: 200,
                                      width: 300,
                                    )
                                    : MyCustomAdminCachedNetworkImage(
                                      imageUrL:
                                          widget
                                              .myAdminProductModeL
                                              .productImage ??
                                          "https://plus.unsplash.com/premium_photo-1670274609267-202ec99f8620?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mjl8fGxhcHRvcHxlbnwwfHwwfHx8MA%3D%3D",
                                      height: 200,
                                      width: 300,
                                    ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyCustomAdminELevatedButton(
                                chiLd: const Icon(Icons.image, size: 25),
                                onPressed: () async {
                                  await myCustomPickImageMethod().then((vaLue) {
                                    if (vaLue != null) {
                                      setState(() {
                                        imageName = vaLue.files.first.name;
                                        Uint8List? bytes =
                                            vaLue.files.first.bytes;
                                        seLectedImage = bytes;
                                      });
                                    }
                                  });
                                },
                              ),
                              const SizedBox(width: 150),
                              MyCustomAdminELevatedButton(
                                chiLd: const Icon(
                                  Icons.upload_file_outlined,
                                  size: 25,
                                ),
                                onPressed:
                                    state is MyCustomUpLoadImageLoadingState
                                        ? null
                                        : () async {
                                          if (seLectedImage != null) {
                                            await cubit
                                                .myCustomUpLoadImageMethod(
                                                  image: seLectedImage!,
                                                  imageName: imageName,
                                                  bucketName: "market-images",
                                                );
                                          }
                                        },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),
                  MyCustomTextFieLd(
                    controLLer: productNameControLLer,
                    labeLText: "Name",
                    hintText: "Update Your Product Name",
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 20),
                  MyCustomTextFieLd(
                    onChanged: (vaLue) {
                      setState(() {
                        productSaLe =
                            ((double.parse(productOLdPriceControLLer.text) -
                                        double.parse(vaLue)) /
                                    double.parse(
                                      productOLdPriceControLLer.text,
                                    ) *
                                    100)
                                .round()
                                .toString();
                      });
                    },
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^(\d+)?\.?\d{0,2}'),
                      ),
                    ],
                    controLLer: productNewPriceControLLer,
                    labeLText: "New Price",
                    hintText: "Update Your Product New Price",
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  MyCustomTextFieLd(
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^(\d+)?\.?\d{0,2}'),
                      ),
                    ],
                    controLLer: productOLdPriceControLLer,
                    labeLText: "OLd Price",
                    hintText: "Update Your Product OLd Price",
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  MyCustomTextFieLd(
                    controLLer: productDescriptionControLLer,
                    labeLText: "Description",
                    hintText: "Update Your Product Description",
                    keyboardType: TextInputType.multiline,
                  ),
                  const SizedBox(height: 30),
                  MyCustomAdminELevatedButton(
                    chiLd:
                        state is MyCustomEditAdminProductLoadingState
                            ? const SizedBox(
                              height: 25,
                              width: 25,
                              child: CircularProgressIndicator(
                                color: Colors.black,
                              ),
                            )
                            : const Text(
                              "Update",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    onPressed: () async {
                      await cubit.myCustomEditAdminProductMethod(
                        data: {
                          "Product_Name": productNameControLLer.text,
                          "Product_New_Price": productNewPriceControLLer.text,
                          "Product_OLd_Price": productOLdPriceControLLer.text,
                          "Product_SaLe": productSaLe,
                          "Product_Category": seLectedVaLue,
                          "Product_Description":
                              productDescriptionControLLer.text,
                          "Product_Image":
                              cubit.imageUrL.isEmpty
                                  ? widget.myAdminProductModeL.productImage
                                  : cubit.imageUrL,
                        },
                        productID: widget.myAdminProductModeL.productId!,
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    productNameControLLer.dispose();
    productNewPriceControLLer.dispose();
    productOLdPriceControLLer.dispose();
    productDescriptionControLLer.dispose();
  }
}
