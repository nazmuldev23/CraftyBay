import 'package:e_commerce0/features/shared/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../home/presentation/controllers/main_nav_controller.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_,__) {
        _backToHome();
      },//device backButton use
      child: Scaffold(
        appBar: AppBar(
          title: Text('Wish List'),
          leading: BackButton(onPressed:_backToHome ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8
              ),
              itemCount: 10,//Category item Count
              itemBuilder: (context, index) {
                return FittedBox(child: Product_Card());
              }
          ),
        ),
      ),
    );
  }
  void _backToHome() {
    Get.find<MainNavController>().backToHome();
  }
}
