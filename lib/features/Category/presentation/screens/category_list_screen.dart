import 'package:e_commerce0/features/shared/presentation/widgets/productCategoryItem.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../home/presentation/controllers/main_nav_controller.dart';

class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_,__) {
        _backToHome();
      },//device backButton use
      child: Scaffold(
        appBar: AppBar(
          title: Text('Categories'),
          leading: BackButton(onPressed:_backToHome ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8
              ),
              itemCount: 10,//Category item Count
              itemBuilder: (context, index) {
                return FittedBox(child: ProductCategoryItem());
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
