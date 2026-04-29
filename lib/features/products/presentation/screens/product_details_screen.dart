import 'package:e_commerce0/features/products/presentation/widget/color_picker.dart';
import 'package:e_commerce0/features/products/presentation/widget/product_image_slider.dart';
import 'package:e_commerce0/features/products/presentation/widget/size_picker.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/inc_dec_button.dart';
import 'package:flutter/material.dart';
import '../../../../app/app_colors.dart';
import '../widget/total_Price_and_CartSection.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  static const String name = '/product-details';

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Product Details'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ProductImageSlider(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Nike A123 - New Edition of Jordan Sports',
                                    style: textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Wrap(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            size: 24,
                                            color: Colors.amber,
                                          ),
                                          Text(
                                            '4.2',
                                            style: TextStyle(fontSize: 18),
                                          ),
                                        ],
                                      ), //Rate
                                      TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          'Reviews',
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: AppColors.themeColor,
                                          ),
                                        ),
                                      ),

                                      Card(
                                        color: AppColors.themeColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(4),
                                          child: Icon(
                                            Icons.favorite_outline,
                                            size: 18,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ), //Icons Button
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 80,
                              child: IncDecButton(onChange: (int value) {}),
                            ),
                          ],
                        ),
                        Text('Color', style: TextStyle(fontSize: 18)),
                        ColorPicker(
                          colors: ['Red', 'White', 'Black'],
                          onSelected: (String color) {},
                        ),
                        const SizedBox(height: 8),
                        Text('Size', style: TextStyle(fontSize: 18)),
                        SizePicker(
                          Size: ['S', 'M', 'L', 'XL', 'XXL'],
                          onSelected: (String size) {},
                        ),
                        const SizedBox(height: 8),
                        Text('Description', style: TextStyle(fontSize: 18)),
                        Text(
                          '''A description is a communication—verbal, written, or visual—that provides specific details about the characteristics, features, or qualities of a person,A description is a communication—verbal, written, or visual—that provides specific details about the characteristics, features, or qualities of a person, place, object, or concept to create a vivid mental image. As one of the four main rhetorical modes (along with narration, exposition, and argumentation), it aims to inform or evoke a clear, understanding of the subject''',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          TotalPriceAndCartSection(textTheme: textTheme),
        ],
      ),
    );
  }
}

//47:20
