import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/utils/responsive.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_sidebar.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.sidebar, required this.child});

  final AppSidebar sidebar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            Expanded(child: _Content(child: child)),
            sidebar,
          ],
        ),
      );
    }

    return Scaffold(
      endDrawer: Drawer(child: sidebar),
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Builder(
            builder: (context) => IconButton(
              tooltip: 'القائمة',
              onPressed: () => Scaffold.of(context).openEndDrawer(),
              icon: const Icon(Icons.menu_rounded, color: AppColors.navy),
            ),
          ),
        ],
      ),
      body: _Content(child: child),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.contentMaxWidth(context),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
