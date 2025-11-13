/// Predefined radii with adaptive helper for responsive rounding.
class AppRadius {
  AppRadius._();

  static const double sm = 16;
  static const double md = 22;
  static const double lg = 28;
  static const double xl = 40;

  static double adaptive(double width, {double base = md}) {
    if (width >= 1200) return base + 16;
    if (width >= 900) return base + 10;
    if (width >= 600) return base + 6;
    return base;
  }
}
