import 'package:admin/features/Validity/view/validity_screen.dart';
import 'package:admin/features/group/presentation/pages/category_page.dart';
import 'package:admin/features/purchase/presentation/pages/purchase.dart';
import 'package:admin/features/chart/chart_main_screen.dart';
import 'package:admin/features/report/reports_screen.dart';

import 'package:flutter/material.dart';

import 'core/strings/colors.dart';
import 'core/widgets/responsive_sized_box.dart';
import 'design/EvacuationPlanPage.dart';
import 'features/inventory/view/inventory_reports_screen.dart';
import 'features/item/presentation/pages/add_product_screen.dart';
import 'features/item/presentation/pages/show_items.dart';

import 'features/requests/presentation/pages/display_reg_requests.dart';
import 'features/settings/view/settings_page.dart';
import 'features/suppliers/presentation/pages/suppliers_page.dart';
import 'home_screen.dart';

var width = 220.0; //عرض الslide
double heightScale = 1.1; //ارتفاع الابيض بالرسم
double verticalOffset = -20.0;

class NavBar extends StatefulWidget {
  @override
  _NavBarState createState() => _NavBarState();
}

double getSidebarWidth(BuildContext context) {
  return MediaQuery.of(context).size.width * 0.15;
}

double getResponsiveFontSize(BuildContext context) {
  return MediaQuery.of(context).size.width * 0.02;
}

class _NavBarState extends State<NavBar> {
  List<IconData> icons = [
    Icons.home,

    Icons.add_shopping_cart_sharp,
    Icons.account_tree_outlined,
    Icons.note_add,
    Icons.design_services,
    Icons.inventory_outlined,
    Icons.person_add,
    Icons.shopping_cart_outlined,
    Icons.report_outlined,
    Icons.inventory_2_outlined,
    Icons.assignment_late,
    Icons.local_offer_outlined,
    Icons.settings,
  ];

  List<String> iconNames = [
    'الصفحة الرئيسية',
    'عرض الطلبيات',
    'عرض المجموعات',
    'اضافة بطاقة مادة',
    ' التصميم',
    'طلبات تحتاج الى مراجعة',
    'اضافة بطاقة مورّد',
    "عرض المنتجات",
    "التقارير",
    "الجرد",
    'صلاحية المواد',
    'العروض',
    'الإعدادات',
  ];

  List<bool> selected = [
    true,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];
  int currentIndex = 0;

  void select(int index) {
    setState(() {
      for (int i = 0; i < selected.length; i++) {
        selected[i] = i == index;
      }
      currentIndex = index;
    });
  }

  Widget getCurrentView() {
    switch (currentIndex) {
      case 0:
        return HomeView();
      case 1:
        return OrdersDashboard();
      case 2:
        return CategoryPage();
      case 3:
        return AddProductScreen();
      case 4:
        return EvacuationPage();
      case 5:
        return DisplayRegRequests();
      case 6:
        return ProviderListPage();
      case 7:
        return ShowItems();

      case 8:
        return ReportScreen();
      case 9:
        return ReportsScreen();
      case 10:
        return ValidityScreen();
      case 11:
        return ChartMainScreen();

      case 12:
        return SettingsPage();

      default:
        return HomeView();
    }
  }

  final globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backColorApp,
      key: globalKey,
      body: Container(
        decoration: BoxDecoration(color: colorApp),
        child: Row(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.only(left: 10, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: backColorApp,
                  borderRadius: BorderRadius.circular(radius),
                ),
                child: getCurrentView(),
              ),
            ),
            SizedBox(
              width: width,
              child: Padding(
                padding: const EdgeInsets.only(top: 35.0),
                child: Column(
                  children: List.generate(iconNames.length, (index) {
                    return NavBarItem(
                      icon: icons[index],

                      name: iconNames[index],
                      selected: selected[index],
                      onTap: () => select(index),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavBarItem extends StatefulWidget {
  final VoidCallback onTap;
  final IconData icon;
  final bool selected;
  final String name;

  const NavBarItem({
    super.key,
    required this.onTap,
    required this.selected,
    required this.name,
    required this.icon,
  });

  @override
  _NavBarItemState createState() => _NavBarItemState();
}

class _NavBarItemState extends State<NavBarItem> with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;

  late Animation<double> _anim1;
  late Animation<double> _anim2;
  late Animation<double> _anim3;
  late Animation<Color?> _color;
  late Animation<Color?> _colorBack;

  bool hovered = false;

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 250),
    );
    _controller2 = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 275),
    );

    _anim1 = Tween<double>(begin: width, end: 200.0).animate(_controller1);
    _anim2 = Tween<double>(begin: width, end: 10.0).animate(_controller2);
    _anim3 = Tween<double>(begin: width, end: 30.0).animate(_controller2);
    _color = ColorTween(
      begin: backColorApp,
      end: Colors.black,
    ).animate(_controller2);
    _colorBack = ColorTween(begin: Colors.white, end: colorApp).animate(_controller2);
    _controller1.addListener(() => setState(() {}));
    _controller2.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(NavBarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.selected) {
      _controller1.reverse();
      _controller2.reverse();
    } else {
      _controller1.forward();
      _controller2.forward();
    }
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => hovered = true),
        onExit: (_) => setState(() => hovered = false),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.07,
          color: hovered && !widget.selected
              ? Colors.white12
              : Colors.transparent,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: CurvePainter(
                  value1: verticalOffset,
                  animValue1: _anim3.value,
                  animValue2: _anim2.value,
                  animValue3: _anim1.value,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,

                    children: [
                      Icon(widget.icon, color: _colorBack.value),

                      ResponsiveSizedBox(widthPercent: 0.01),
                      Text(
                        widget.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _color.value,
                          fontSize: generaleFontSize,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CurvePainter extends CustomPainter {
  final double value1;
  final double animValue1;
  final double animValue2;
  final double animValue3;

  CurvePainter({
    required this.value1,
    required this.animValue1,
    required this.animValue2,
    required this.animValue3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final paint = Paint()
      ..color = backColorApp
      ..style = PaintingStyle.fill;

    path.moveTo(0, value1);
    path.quadraticBezierTo(
      0,
      value1 + 20 * heightScale,
      width - animValue3,
      value1 + 20 * heightScale,
    );
    path.lineTo(width - animValue1, value1 + 20 * heightScale);
    path.quadraticBezierTo(
      width - animValue2,
      value1 + 20 * heightScale,
      width - animValue2,
      value1 + 40 * heightScale,
    );
    path.lineTo(0, value1 + 40 * heightScale);
    path.close();

    // منحنى سفلي
    path.moveTo(0, value1 + 80 * heightScale);
    path.quadraticBezierTo(
      0,
      value1 + 60 * heightScale,
      width - animValue3,
      value1 + 60 * heightScale,
    );
    path.lineTo(width - animValue1, value1 + 60 * heightScale);
    path.quadraticBezierTo(
      width - animValue2,
      value1 + 60 * heightScale,
      width - animValue2,
      value1 + 40 * heightScale,
    );
    path.lineTo(0, value1 + 40 * heightScale);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
