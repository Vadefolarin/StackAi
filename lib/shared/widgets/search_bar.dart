import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// Search bar widget with profile picture
class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    this.onSearch,
    this.onProfileTap,
    this.profileImageUrl,
  });

  final VoidCallback? onSearch;
  final VoidCallback? onProfileTap;
  final String? profileImageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 24.w, right: 16.w),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onSearch,
              child: Container(
                height: 56.h,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/home/stack_ai.svg',
                      // width: 24.w,
                      // height: 24.h,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      AppConstants.searchHint,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 24.r,
              backgroundColor: AppColors.primaryMain,
              backgroundImage: profileImageUrl != null
                  ? NetworkImage(profileImageUrl!)
                  : null,
              child: profileImageUrl == null
                  ? Image.asset('assets/images/home/dp.png')
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
