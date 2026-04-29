import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/Category/presentation/screens/category_list_screen.dart';
import 'package:e_commerce0/features/Wishlist/presentation/screens/wish_list_screen.dart';
import 'package:e_commerce0/features/carts/presentation/screens/cart_list_screen.dart';
import 'package:e_commerce0/features/home/presentation/controllers/main_nav_controller.dart';
import 'package:e_commerce0/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavHolderScreen extends StatefulWidget {

  static const String name = '/bottom-nav-holder';

  const BottomNavHolderScreen({super.key});

  @override
  State<BottomNavHolderScreen> createState() => _BottomNavHolderScreenState();
}

class _BottomNavHolderScreenState extends State<BottomNavHolderScreen> {
  final List<Widget> _screens = [
    HomeScreen(),
    CategoryListScreen(),
    CartListScreen(),
    WishListScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainNavController>(
      builder: (mainNavController) {
        return Scaffold(
          body: _screens[mainNavController.currentIndex],
          bottomNavigationBar: NavigationBar(
            selectedIndex: mainNavController.currentIndex,
            onDestinationSelected: mainNavController.changeIndex,
            destinations: [
                NavigationDestination(icon: Icon(Icons.home), label: context.localization.home,),
                NavigationDestination(icon: Icon(Icons.dashboard_customize_outlined), label: context.localization.categories,),
                NavigationDestination(icon: Icon(Icons.reviews_outlined), label: context.localization.cart,),
                NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: context.localization.wishlist,),
              ],
          ),
        );
      }
    );
  }
}

