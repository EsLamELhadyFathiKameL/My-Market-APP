import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/my_custom_product_model.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_comment.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyCustomCommentsListView extends StatelessWidget {
  const MyCustomCommentsListView({super.key, required this.myProductModeL});
  final MyCustomProductModeL myProductModeL;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Supabase.instance.client
          .from("Comments")
          .stream(primaryKey: ["ID"])
          .eq("For_Product", myProductModeL.productId!)
          .order("Created_At"),
      builder: (context, snapshot) {
        List<Map<String, dynamic>>? data = snapshot.data;
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: MyCustomCircLeProgressIndicator());
        } else if (snapshot.hasData) {
          return ListView.separated(
            itemBuilder:
                (context, index) => MyCustomComment(commentData: data![index]),
            separatorBuilder:
                (context, index) =>
                    const Divider(color: Colors.grey, thickness: 1, height: 40),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: data?.length ?? 0,
          );
        } else {
          return const Center(
            child: Text("Something Went Wrong, Please Try Again."),
          );
        }
      },
    );
  }
}
