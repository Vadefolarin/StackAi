import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/action_button.dart';
import '../../../../shared/widgets/balance_card.dart';
import '../../../../shared/widgets/bottom_nav_bar.dart';
import '../../../../shared/widgets/promo_banner.dart';
import '../../../../shared/widgets/search_bar.dart';
import '../../../../shared/widgets/section_card.dart';
import '../../../../shared/widgets/tab_bar.dart';

/// Dashboard page implementation
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedTabIndex = 0;
  int _selectedNavIndex = 0;
  bool _isBalanceVisible = true;

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24.h),

            const CustomSearchBar(),
            SizedBox(height: 16.h),

            CustomTabBar(
              selectedIndex: _selectedTabIndex,
              onTabChanged: (index) {
                setState(() {
                  _selectedTabIndex = index;
                });
              },
            ),
            SizedBox(height: 6.h),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Crypto section
                    SectionCard(
                      title: AppConstants.sectionCrypto,
                      title2: AppConstants.sectionGiftCards,
                      children2: [
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_p2p.svg',
                          ),
                          label: AppConstants.actionP2P,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_buy.svg',
                          ),
                          label: AppConstants.actionBuy,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_sell.svg',
                          ),
                          label: AppConstants.actionSell,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_send.svg',
                          ),
                          label: AppConstants.actionSend,
                          onTap: () {},
                        ),
                      ],

                      children: [
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_p2p.svg',
                          ),
                          label: AppConstants.actionP2P,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/crypto_buy.svg',
                          ),
                          label: AppConstants.actionBuy,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/crypto_sell.svg',
                          ),
                          label: AppConstants.actionSell,
                          onTap: () {},
                        ),
                        ActionButton(
                          icon: SvgPicture.asset(
                            'assets/icons/home/home_send.svg',
                          ),
                          label: AppConstants.actionSend,
                          onTap: () {},
                        ),
                      ],
                    ),

                    // // Gift Cards section

                    // SectionCard(
                    //   title: AppConstants.sectionGiftCards,
                    //   children: [
                    //     ActionButton(
                    //       icon: const Icon(Icons.people),
                    //       label: AppConstants.actionP2P,
                    //       onTap: () {},
                    //     ),
                    //     ActionButton(
                    //       icon: const Icon(Icons.shopping_cart),
                    //       label: AppConstants.actionBuy,
                    //       onTap: () {},
                    //     ),
                    //     ActionButton(
                    //       icon: const Icon(Icons.swap_horiz),
                    //       label: AppConstants.actionSell,
                    //       onTap: () {},
                    //     ),
                    //     ActionButton(
                    //       icon: const Icon(Icons.send),
                    //       label: AppConstants.actionSend,
                    //       onTap: () {},
                    //     ),
                    //   ],
                    // ),

                    // Available Balance card
                    BalanceCard(
                      balance: '₦2300.00',
                      isBalanceVisible: _isBalanceVisible,
                      onToggleVisibility: _toggleBalanceVisibility,
                      onSeeLedger: () {},
                      onSend: () {},
                      onFund: () {},
                      onSwapFX: () {},
                      onPayments: () {},
                    ),

                    // Promotional banner
                    PromoBanner(onExplore: () {}),

                    // Carousel indicators
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          3,
                          (index) => Container(
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            width: index == 0 ? 8.w : 6.w,
                            height: 6.w,
                            decoration: BoxDecoration(
                              color: index == 0
                                  ? AppColors.textSecondary
                                  : AppColors.textSecondary.withValues(
                                      alpha: 0.3,
                                    ),
                              borderRadius: BorderRadius.circular(3.r),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
      ),
    );
  }
}
