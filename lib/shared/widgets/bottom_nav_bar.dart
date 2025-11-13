import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// Bottom navigation bar widget
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 70.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: 'assets/icons/bottom_tabs/home.svg',
                label: AppConstants.navHome,
                index: 0,
              ),
              _buildNavItem(
                context,
                icon: 'assets/icons/bottom_tabs/transaction.svg',
                label: AppConstants.navTransaction,
                index: 1,
              ),
              _buildNavItem(
                context,
                icon: 'assets/icons/bottom_tabs/reward.svg',
                label: AppConstants.navRewards,
                index: 2,
              ),
              _buildNavItem(
                context,
                icon: 'assets/icons/bottom_tabs/settings.svg',
                label: AppConstants.navSettings,
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required String icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            color: isSelected ? AppColors.navActive : AppColors.navInactive,
          ),
          // Icon(
          //   icon,
          //   color: isSelected ? AppColors.navActive : AppColors.navInactive,
          //   size: 24.sp,
          // ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isSelected ? AppColors.navActive : AppColors.navActive,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
