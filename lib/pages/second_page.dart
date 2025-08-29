import 'package:flutter/material.dart';
import 'package:fundamentals/components/custom_appbar.dart';
import 'package:fundamentals/themes/color_schemes.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightgray,
      appBar: CustomAppbar(
        title: 'second page',
        showBackButton: false, 
      ),
    );
  }
}