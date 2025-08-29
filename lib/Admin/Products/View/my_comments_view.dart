import 'package:flutter/material.dart';
import 'package:my_market_app/Admin/Products/Logic/ModeL/my_custom_admin_product_model.dart';
import 'package:my_market_app/Admin/Products/View/Widgets/my_custom_admin_comment_card.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyCustomCommentsView extends StatefulWidget {
  const MyCustomCommentsView({super.key, required this.myAdminProductModeL});
  final MyCustomAdminProductModeL myAdminProductModeL;

  @override
  State<MyCustomCommentsView> createState() => _MyCustomCommentsViewState();
}

class _MyCustomCommentsViewState extends State<MyCustomCommentsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(context, titLe: "Comments"),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: StreamBuilder(
          stream: Supabase.instance.client
              .from("Comments")
              .stream(primaryKey: ["ID"])
              .eq("For_Product", widget.myAdminProductModeL.productId!)
              .order("Created_At"),
          builder: (context, snapshot) {
            List<Map<String, dynamic>>? data = snapshot.data;
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: MyCustomCircLeProgressIndicator());
            } else if (snapshot.hasData) {
              if (data!.isEmpty) {
                return const Center(
                  child: Text(
                    "No Comments Found For This Product.",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                );
              } else {
                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemBuilder:
                      (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: MyCustomAdminCommentCard(
                          commentData: data[index],
                        ),
                      ),
                  itemCount: data.length,
                );
              }
            } else {
              return const Center(
                child: Text(
                  "Something Went Wrong, PLease Try Again.",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
