/// Editorial motion timings calibrated to smooth 250–600ms transitions.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 250);
  static const Duration medium = Duration(milliseconds: 380);
  static const Duration slow = Duration(milliseconds: 550);
  static const Duration staggerDelay = Duration(milliseconds: 70);
  static const Duration counter = Duration(milliseconds: 900);
}
