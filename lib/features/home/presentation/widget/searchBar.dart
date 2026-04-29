import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:flutter/material.dart';

class searchBar extends StatelessWidget {
  const searchBar({
    super.key,
    required this.context,
  });

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return TextField(
            onSubmitted: (String? text){},
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: context.localization.search,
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