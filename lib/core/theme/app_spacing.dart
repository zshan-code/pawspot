import 'package:material_ui/material_ui.dart';

/// A 4/8 spacing scale. Every gap and pad in the app comes from here.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
  static const double huge = 64;
}

/// Shared corner radii. Cards use [m], pills are fully rounded.
abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double pill = 999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(m));
  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
  static const BorderRadius pillBorder = BorderRadius.all(
    Radius.circular(pill),
  );
}

/// Short, consistent motion. Nothing bounces for the sake of it.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 160);
  static const Duration medium = Duration(milliseconds: 260);
  static const Duration slow = Duration(milliseconds: 420);
}

/// Layout breakpoints shared by the shell and all grids.
abstract final class AppBreakpoints {
  static const double compact = 600;
  static const double medium = 900;
}
