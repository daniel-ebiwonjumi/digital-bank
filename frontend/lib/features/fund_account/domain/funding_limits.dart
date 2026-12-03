abstract final class FundingLimits {
  static const double minimumNaira = 1000; //TODO: crosscheck with the backend
  static const double maximumNaira = 100000099; //TODO: crosscheck with the backend

  static bool isWithinLimits(double amountInNaira) {
    return amountInNaira.isFinite &&
        amountInNaira >= minimumNaira &&
        amountInNaira <= maximumNaira;
  }
}