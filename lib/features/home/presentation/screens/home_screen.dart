import 'package:e_commerce0/app/asset_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/presentation/widgets/appBarIcon_Button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white30,
        title: SvgPicture.asset(AssetsPaths.logoNavSvg),
        actions: [
          AppBarIconButton(onTap: () {}, iconData: Icons.person_2_outlined,),
          AppBarIconButton(onTap: () {}, iconData: Icons.call_outlined),
          AppBarIconButton(onTap: () {}, iconData: Icons.notifications_outlined)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [const SizedBox(height: 16,),build_searchBar()],
        ),
      ),
    );
  }

  Widget build_searchBar() {
    return TextField(
            onSubmitted: (String? text){},
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey),
              fillColor: Colors.grey.shade200,
              filled: true,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              prefixIcon: Icon(Icons.search,color: Colors.grey,),
            ),
          );
  }
}

