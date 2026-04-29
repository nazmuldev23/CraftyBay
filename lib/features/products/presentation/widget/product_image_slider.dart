import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/asset_paths.dart';
import 'package:flutter/material.dart';

class ProductImageSlider extends StatefulWidget {
  const ProductImageSlider({super.key});

  @override
  State<ProductImageSlider> createState() => _ProductImageSliderState();
}

class _ProductImageSliderState extends State<ProductImageSlider> {
  ValueNotifier<int> _currentIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 220,
            // autoPlay: true,
            viewportFraction: 1, //0.8
            onPageChanged: (int index, CarouselPageChangedReason reason) {
              _currentIndex.value = index;
            },
          ),
          items: [1, 2, 3, 4].map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  color: AppColors.themeColor.withOpacity(0.1),
                  child: Image.asset(AssetsPaths.dummyImagePng),
                ); //Text('Home Banner Slider', style: TextStyle(fontSize: 16.0),)
              },
            );
          }).toList(),
        ),
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: ValueListenableBuilder(
            valueListenable: _currentIndex,
            builder: (context, value, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 4; i++)
                    Container(
                      width: 12,
                      height: 12,
                      margin: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: value == i ? AppColors.themeColor : null,
                        border: Border.all(color: Colors.grey), //outline
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

//21:12
