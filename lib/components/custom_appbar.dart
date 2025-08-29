import 'package:flutter/material.dart';
import 'package:fundamentals/themes/color_schemes.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  const CustomAppbar({
    Key? key,
    required this.title,
    this.actionIcon,
    this.onActionPressed,
    this.showBackButton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 4,
      backgroundColor: AppColors.skyblue,
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.normal),
      ),
      centerTitle: true,

      // Menampilkan buttonback
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            )
          : null,

           // Opsi untuk menampilkan icon di sebelah kanan
      actions: actionIcon != null
          ? [
              IconButton(
                icon: Icon(actionIcon, color: Colors.white),
                onPressed: onActionPressed,
              ),
            ]
          : [],      

    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
