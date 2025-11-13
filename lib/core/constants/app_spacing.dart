/// Common spacing constants with adaptive helpers based on device width.
class AppSpacing {
  AppSpacing._();

  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  /// Provides responsive padding that scales with screen width.
  static double adaptive(double width, {double base = md}) {
    if (width >= 1200) return base + 24;
    if (width >= 900) return base + 16;
    if (width >= 600) return base + 8;
    return base;
  }
}
