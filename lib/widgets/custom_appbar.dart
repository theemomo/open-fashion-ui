import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/constants/app_colors.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final bool isDark;
  const CustomAppbar({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: const EdgeInsets.only(right: 15),
      backgroundColor: isDark ? AppColors.primaryColor : Colors.white,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: true,
      toolbarHeight: kToolbarHeight,
      leadingWidth: 40,
      title: SvgPicture.asset(
        'assets/svgs/open_fashion.svg',
        width: 78.08,
        color: !isDark ? AppColors.primaryColor : Colors.white,
      ),
      leading: Container(
        margin: const EdgeInsets.only(left: 15),
        child: SvgPicture.asset(
          'assets/svgs/menu.svg',
          color: !isDark ? AppColors.primaryColor : Colors.white,
        ),
      ),
      actions: [
        SvgPicture.asset(
          'assets/svgs/Search.svg',
          width: 24,
          color: !isDark ? AppColors.primaryColor : Colors.white,
        ),
        Gap(20),
        SvgPicture.asset(
          'assets/svgs/shopping_bag.svg',
          width: 24,
          color: !isDark ? AppColors.primaryColor : Colors.white,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
