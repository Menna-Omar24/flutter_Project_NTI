import 'package:flutter/material.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_size.dart';
import '../../data/model/my_favorite_model.dart';
import 'custom_card_of_item_fav.dart';

class CustomListOfItemsFav extends StatelessWidget {
  const CustomListOfItemsFav({
    super.key,
    required this.data,
  });

  final List<ProductModel> data;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSize.h20),
        child: ListView.separated(
          padding: EdgeInsets.all(0),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {},
              child: CustomCardOfItemFav(
                product: data[index],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppSize.h26,
              ),
              child: Divider(
                color: AppColor.primaryColor,
              ),
            );
          },
          itemCount: data.length,
        ),
      ),
    );
  }
}
