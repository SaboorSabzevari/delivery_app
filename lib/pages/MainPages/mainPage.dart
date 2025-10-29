
import 'package:delivery_app/pages/MainPages/setting/settingPage.dart';
import 'package:delivery_app/pages/MainPages/wallet/availableAmountPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import 'home/homePage.dart';
import 'order/orderPage.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 4);
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: const [
        OrdersPage(),
        WalletPage(),
        SettingsPage(),
        OrdersPage(),
        HomePage(),
      ],
      items: _navBarsItems(),
      navBarStyle: NavBarStyle.style16,
      backgroundColor: Colors.white,
    );
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: NavSvgIcon(
          controller: _controller,
          index: 0,
          asset: "assets/svg/setting-2.svg",
        ),
        title: ("تنظیمات"),
        activeColorPrimary: const Color(0xff1D668E),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: NavSvgIcon(
          controller: _controller,
          index: 1,
          asset: "assets/svg/wallet.svg",
        ),
        title: ("مقدار موجودی"),
        activeColorPrimary: const Color(0xff1D668E),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: NavSvgIcon(
          controller: _controller,
          index: 2,
          asset: "assets/svg/scanner.svg",
        ),

        activeColorPrimary: const Color(0xff1D668E),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: NavSvgIcon(
          controller: _controller,
          index: 3,
          asset: "assets/svg/box.svg",
        ),
        title: ("سفارشات"),
        activeColorPrimary: const Color(0xff1D668E),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: NavSvgIcon(
          controller: _controller,
          index: 4,
          asset: "assets/svg/home-2.svg",
        ),
        title: ("خانه"),
        activeColorPrimary: const Color(0xff1D668E),
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }
}

// Used this widget for colorize the selected Icon in bottom navigation bar, because the
class NavSvgIcon extends StatelessWidget {
  final PersistentTabController controller;
  final int index;
  final String asset;

  const NavSvgIcon({
    super.key,
    required this.controller,
    required this.index,
    required this.asset,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final bool isSelected = controller.index == index;
        if (index == 2) {
          return SvgPicture.asset(
            asset,
            width: 24,
            height: 24,

          );
        }
        final Color color =
        isSelected ? const Color(0xff1D668E) : Colors.grey.shade300;
        return SvgPicture.asset(
          asset,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        );
      },
    );
  }
}
