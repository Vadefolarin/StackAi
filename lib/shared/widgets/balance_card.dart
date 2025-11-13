import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// Balance card widget with gradient background
class BalanceCard extends StatelessWidget {
  const BalanceCard({
    super.key,
    required this.balance,
    this.isBalanceVisible = true,
    this.onToggleVisibility,
    this.onSeeLedger,
    this.onSend,
    this.onFund,
    this.onSwapFX,
    this.onPayments,
  });

  final String balance;
  final bool isBalanceVisible;
  final VoidCallback? onToggleVisibility;
  final VoidCallback? onSeeLedger;
  final VoidCallback? onSend;
  final VoidCallback? onFund;
  final VoidCallback? onSwapFX;
  final VoidCallback? onPayments;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF4FF6B), Color(0xFFEED33B), Color(0xFFD3DE43)],
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppConstants.availableBalance,
                style: TextStyle(
                  color: Color(0xFF404040),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              GestureDetector(
                onTap: onSeeLedger,
                child: Text(
                  AppConstants.seeLedgerBalance,
                  style: TextStyle(
                    color: Color(0xFF404040),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isBalanceVisible ? balance : '••••••',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 16.w),
              GestureDetector(
                onTap: onToggleVisibility,
                child: Icon(
                  isBalanceVisible ? Icons.visibility : Icons.visibility_off,
                  color: Color(0xFF404040),
                  size: 20.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionButton(
                context,
                icon: 'assets/icons/home/send.svg',
                label: AppConstants.actionSend,
                onTap: onSend,
              ),
              _buildActionButton(
                context,
                icon: 'assets/icons/home/fund.svg',
                label: AppConstants.actionFund,
                onTap: onFund,
              ),
              _buildActionButton(
                context,
                icon: 'assets/icons/home/swap_fx.svg',
                label: AppConstants.actionSwapFX,
                onTap: onSwapFX,
              ),
              _buildActionButton(
                context,
                icon: 'assets/icons/home/payment.svg',
                label: AppConstants.actionPayments,
                onTap: onPayments,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(icon),
          SizedBox(height: 8.h),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
