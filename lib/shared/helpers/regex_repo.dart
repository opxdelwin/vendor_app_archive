class RegexRepository {
  static String coordinatesMatcher =
      r'^[-+]?([1-8]?\d(\.\d+)?|90(\.0+)?),\s*[-+]?(180(\.0+)?|((1[0-7]\d)|([1-9]?\d))(\.\d+)?)$';

  static String onlyNumber = r'^-?(\d+(\.\d+)?|\.\d+)$';

  /// matches exactly 10 digits.
  static String phoneNumberMatcher = r'^\+91\d{10}$';
}
