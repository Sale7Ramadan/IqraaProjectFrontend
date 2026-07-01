import 'package:flutter/widgets.dart';

class Responsive {
  const Responsive._();

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 900;
  }

  static double contentMaxWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1200) return 980;
    if (width >= 900) return 760;
    return width;
  }
}
