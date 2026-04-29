import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/asset_paths.dart';
import 'package:flutter/material.dart';

class HomeBannerSlider extends StatefulWidget {
  const HomeBannerSlider({
    super.key,
  });

  @override
  State<HomeBannerSlider> createState() => _HomeBannerSliderState();
}

class _HomeBannerSliderState extends State<HomeBannerSlider> {

  ValueNotifier<int> _currentIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 150,
            // autoPlay: true,
            viewportFraction: 1,//0.8
            onPageChanged: (int index,CarouselPageChangedReason reason) {
              _currentIndex.value = index;
            },
          ),
          items: [1,2,3,4].map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(
                      color: AppColors.themeColor,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Image.asset(AssetsPaths.dummyImagePng),
                          SizedBox(width: 10,),
                          Column(
                            children: [
                              Text('Eid Mubarak\nSpecial Deal\nSave 30%',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white

                                ),
                              ),
                              ElevatedButton(onPressed: () {}, child: Text('Buy now',style: TextStyle(color: AppColors.themeColor),))
                            ],
                          )
                        ],
                      ),
                    )
                );//Text('Home Banner Slider', style: TextStyle(fontSize: 16.0),)
              },
            );
          }).toList(),
        ),
        ValueListenableBuilder(
          valueListenable: _currentIndex,
          builder: (context, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i=0; i<4; i++)
                  Container(
                    width: 12,
                    height: 12,
                    margin: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: value == i ? AppColors.themeColor : null,
                      border: Border.all(color: Colors.grey)//outline
                    ),
                  )
              ],
            );
          }
        )


      ],
    );
  }
}