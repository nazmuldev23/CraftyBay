import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/asset_paths.dart';
import 'package:e_commerce0/features/carts/presentation/widget/total_price_and_checkout_section.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/inc_dec_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/constants.dart';
import '../../../home/presentation/controllers/main_nav_controller.dart';

class CartListScreen extends StatefulWidget {
  const CartListScreen({super.key});

  @override
  State<CartListScreen> createState() => _CartListScreenState();
}

class _CartListScreenState extends State<CartListScreen> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        _backToHome();
      }, //device backButton use
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Cart'),
          leading: BackButton(onPressed: _backToHome),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: 15,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white,
                    elevation: 4,
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    shadowColor: AppColors.themeColor.withOpacity(0.3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.all(4),
                          decoration:BoxDecoration(),
                          child: Image.asset(
                            AssetsPaths.dummyImagePng,
                            height: 80,
                            width: 80,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Nike A123 - New Edition of Jordan Sports',
                                          maxLines: 1,
                                          style: textTheme.bodySmall?.copyWith(
                                            fontWeight: FontWeight.w500
                                          )
                                          ),
                                        Text('Size: XL Color: Red',style: textTheme.bodySmall?.copyWith(
                                          color: Colors.grey,
                                        ),)
                                      ],
                                    )
                                    ),
                                    IconButton(onPressed: (){}, icon: Icon(Icons.delete_outline_outlined,color: Colors.grey,))
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${takaSign}100',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.themeColor,
                                      )
                                    ),
                                    IncDecButton(onChange: (int value) {})
                                      ],
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 8);
                },
              ),
            ),
            TotalPriceAndCheckoutSection(textTheme: textTheme),
          ],
        ),
      ),
    );
  }

  void _backToHome() {
    Get.find<MainNavController>().backToHome();
  }
}
//23:33
