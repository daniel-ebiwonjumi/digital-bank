abstract final class FundingLimits {
  static const double minimumNaira = 100;
  static const double maximumNaira = 1000000;

  static bool isWithinLimits(double amountInNaira) {
    return amountInNaira.isFinite &&
        amountInNaira >= minimumNaira &&
        amountInNaira <= maximumNaira;
  }
}