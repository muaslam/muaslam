import 'package:meta/meta.dart';

/// Deterministic rounding modes for integer division in financial and weight
/// calculations.
enum RoundingMode {
  /// Rounds halves (0.5) away from zero (standard commercial rounding).
  halfUp,

  /// Rounds halves toward the nearest even integer (banker's rounding).
  halfEven,

  /// Rounds toward negative infinity.
  floor,

  /// Rounds toward positive infinity.
  ceil,

  /// Rounds toward zero.
  truncate,
}

/// Breakdown of a weight in **Mun** (Maund) plus remaining grams/kg.
///
/// By default in Pakistani/South Asian agricultural mandis, 1 Mun = 40 Kg
/// (`40,000` grams).
@immutable
class MunWeight {
  const MunWeight({
    required this.mun,
    required this.remainderGrams,
    this.gramsPerMun = MandiMath.defaultGramsPerMun,
  });

  /// Whole Mun count (can be negative for deltas/adjustments).
  final int mun;

  /// Remaining grams after extracting [mun] (in `-gramsPerMun < x < gramsPerMun`).
  final int remainderGrams;

  /// Grams per Mun used for this breakdown (default `40000` = 40 Kg).
  final int gramsPerMun;

  /// Total weight in integer grams.
  int get totalGrams => (mun * gramsPerMun) + remainderGrams;

  /// Whole kilograms in the remainder.
  int get remainderWholeKg => remainderGrams ~/ MandiMath.gramsPerKg;

  /// Remaining grams after extracting whole kilograms from [remainderGrams].
  int get remainderExtraGrams => remainderGrams.remainder(MandiMath.gramsPerKg);

  /// Formats as `"2 Mun 15 Kg"` or compact mandi notation `"2-15"`.
  String format({bool compact = false}) {
    final isNegative = totalGrams < 0;
    final absMun = mun.abs();
    final absRemGrams = remainderGrams.abs();
    final kgText = MandiMath.formatGramsNumber(absRemGrams);
    final sign = isNegative ? '-' : '';

    if (compact) {
      return '$sign$absMun-$kgText';
    }
    if (absRemGrams == 0) {
      return '$sign$absMun Mun';
    }
    if (absMun == 0) {
      return '$sign$kgText Kg';
    }
    return '$sign$absMun Mun $kgText Kg';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MunWeight &&
          runtimeType == other.runtimeType &&
          mun == other.mun &&
          remainderGrams == other.remainderGrams &&
          gramsPerMun == other.gramsPerMun;

  @override
  int get hashCode => Object.hash(mun, remainderGrams, gramsPerMun);

  @override
  String toString() =>
      'MunWeight(mun: $mun, remainderGrams: $remainderGrams, gramsPerMun: $gramsPerMun)';
}

/// Breakdown of a weight in **Bori** (bags/sacks) plus loose remaining grams.
@immutable
class BoriWeight {
  const BoriWeight({
    required this.boriCount,
    required this.remainderGrams,
    this.gramsPerBori = MandiMath.defaultGramsPerBori,
  });

  /// Whole Bori count.
  final int boriCount;

  /// Loose remaining grams not forming a full Bori.
  final int remainderGrams;

  /// Grams per Bori for the commodity/packing (e.g. `50000` = 50 Kg).
  final int gramsPerBori;

  /// Total weight in integer grams.
  int get totalGrams => (boriCount * gramsPerBori) + remainderGrams;

  /// Formats as `"4 Bori"` or `"4 Bori + 12.5 Kg"`.
  String format() {
    final isNegative = totalGrams < 0;
    final absBori = boriCount.abs();
    final absRem = remainderGrams.abs();
    final sign = isNegative ? '-' : '';

    if (absRem == 0) {
      return '$sign$absBori Bori';
    }
    final kgText = MandiMath.formatGramsNumber(absRem);
    if (absBori == 0) {
      return '$sign$kgText Kg';
    }
    return '$sign$absBori Bori + $kgText Kg';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BoriWeight &&
          runtimeType == other.runtimeType &&
          boriCount == other.boriCount &&
          remainderGrams == other.remainderGrams &&
          gramsPerBori == other.gramsPerBori;

  @override
  int get hashCode => Object.hash(boriCount, remainderGrams, gramsPerBori);

  @override
  String toString() =>
      'BoriWeight(boriCount: $boriCount, remainderGrams: $remainderGrams, gramsPerBori: $gramsPerBori)';
}

/// Exact integer arithmetic utilities for Mandi POS.
///
/// All monetary values are stored and computed in integer **paisa**
/// (1 Rupee = 100 Paisa).
/// All weights are stored and computed in integer **grams**
/// (1 Kg = 1000 Grams; 1 Mun = 40 Kg = 40,000 Grams by default).
///
/// No IEEE-754 floating-point math is used in monetary or weight calculations,
/// preventing rounding drift across ledgers, invoices, and stock balances.
abstract final class MandiMath {
  /// Number of paisa in 1 Rupee.
  static const int paisaPerRupee = 100;

  /// Basis points per 1% (1% = 100 bps).
  static const int bpsPerPercent = 100;

  /// Basis points denominator representing 100% (10,000 bps = 100%).
  static const int bpsDenominator = 10000;

  /// Number of grams in 1 Kilogram.
  static const int gramsPerKg = 1000;

  /// Standard Pakistani/South Asian agricultural Mun in Kilograms.
  static const int defaultKgPerMun = 40;

  /// Standard Mun weight in grams (`40,000` g).
  static const int defaultGramsPerMun = defaultKgPerMun * gramsPerKg;

  /// Common default Bori (bag) weight in Kilograms (`50` Kg).
  static const int defaultKgPerBori = 50;

  /// Common default Bori weight in grams (`50,000` g).
  static const int defaultGramsPerBori = defaultKgPerBori * gramsPerKg;

  // ---------------------------------------------------------------------------
  // Core Exact Integer Division
  // ---------------------------------------------------------------------------

  /// Divides [numerator] by [denominator] using exact [BigInt] arithmetic and
  /// deterministic [rounding], returning a Dart `int`.
  static int roundDivision(
    BigInt numerator,
    BigInt denominator, {
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    if (denominator == BigInt.zero) {
      throw ArgumentError.value(denominator, 'denominator', 'Must be non-zero');
    }

    var n = numerator;
    var d = denominator;
    if (d.isNegative) {
      n = -n;
      d = -d;
    }

    final q = n ~/ d;
    final r = n.remainder(d);
    if (r == BigInt.zero) {
      return q.toInt();
    }

    final absR2 = r.abs() * BigInt.two;
    final cmp = absR2.compareTo(d);
    final isNeg = n.isNegative;

    switch (rounding) {
      case RoundingMode.truncate:
        return q.toInt();
      case RoundingMode.floor:
        return (isNeg ? q - BigInt.one : q).toInt();
      case RoundingMode.ceil:
        return (isNeg ? q : q + BigInt.one).toInt();
      case RoundingMode.halfUp:
        if (cmp >= 0) {
          return (isNeg ? q - BigInt.one : q + BigInt.one).toInt();
        }
        return q.toInt();
      case RoundingMode.halfEven:
        if (cmp > 0) {
          return (isNeg ? q - BigInt.one : q + BigInt.one).toInt();
        }
        if (cmp == 0 && q.isOdd) {
          return (isNeg ? q - BigInt.one : q + BigInt.one).toInt();
        }
        return q.toInt();
    }
  }

  // ---------------------------------------------------------------------------
  // Paisa / Rupee Conversions & Formatting
  // ---------------------------------------------------------------------------

  /// Converts whole rupees to integer paisa.
  static int wholeRupeesToPaisa(int rupees) => rupees * paisaPerRupee;

  /// Parses a rupee string (e.g. `"1250.50"`, `"1,250"`, `"-40.5"`, `"Rs. 99"`)
  /// into integer paisa without using floating-point arithmetic.
  ///
  /// Throws [FormatException] if the string is invalid or has non-zero digits
  /// beyond 2 decimal places.
  static int rupeesToPaisa(String input) {
    var cleaned = input.trim().replaceAll(',', '').replaceAll('₨', '');
    final prefixRegex = RegExp(r'^(Rs\.?|PKR|INR)\s*', caseSensitive: false);
    cleaned = cleaned.replaceFirst(prefixRegex, '').trim();

    if (cleaned.isEmpty) {
      throw FormatException('Empty currency amount', input);
    }

    var sign = 1;
    if (cleaned.startsWith('-')) {
      sign = -1;
      cleaned = cleaned.substring(1).trim();
    } else if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1).trim();
    }

    cleaned = cleaned.replaceFirst(prefixRegex, '').trim();

    if (cleaned.isEmpty) {
      throw FormatException('Invalid currency amount', input);
    }

    final parts = cleaned.split('.');
    if (parts.length > 2) {
      throw FormatException('Multiple decimal points in amount', input);
    }

    final wholeStr = parts[0].isEmpty ? '0' : parts[0];
    if (!RegExp(r'^\d+$').hasMatch(wholeStr)) {
      throw FormatException('Invalid digits in whole rupee part', input);
    }

    var fracPaisa = 0;
    if (parts.length == 2 && parts[1].isNotEmpty) {
      final fracStr = parts[1];
      if (!RegExp(r'^\d+$').hasMatch(fracStr)) {
        throw FormatException('Invalid digits in paisa part', input);
      }
      if (fracStr.length == 1) {
        fracPaisa = int.parse(fracStr) * 10;
      } else if (fracStr.length == 2) {
        fracPaisa = int.parse(fracStr);
      } else {
        final extra = fracStr.substring(2);
        if (RegExp(r'[1-9]').hasMatch(extra)) {
          throw FormatException(
            'Sub-paisa precision (>2 decimal places) is not supported',
            input,
          );
        }
        fracPaisa = int.parse(fracStr.substring(0, 2));
      }
    }

    final wholeRupees = int.parse(wholeStr);
    return sign * (wholeRupees * paisaPerRupee + fracPaisa);
  }

  /// Formats integer [paisa] into a display string such as `"Rs. 1,250.50"`.
  static String formatPaisa(
    int paisa, {
    String currencySymbol = 'Rs. ',
    bool includeDecimals = true,
    bool useThousandsSeparator = true,
    bool southAsianGrouping = false,
  }) {
    final isNegative = paisa < 0;
    final absPaisa = paisa.abs();
    final wholeRupees = absPaisa ~/ paisaPerRupee;
    final remPaisa = absPaisa % paisaPerRupee;

    var wholeStr = wholeRupees.toString();
    if (useThousandsSeparator) {
      wholeStr = southAsianGrouping
          ? _groupSouthAsian(wholeStr)
          : _groupStandard(wholeStr);
    }

    final sign = isNegative ? '-' : '';
    if (!includeDecimals && remPaisa == 0) {
      return '$sign$currencySymbol$wholeStr';
    }
    final paisaStr = remPaisa.toString().padLeft(2, '0');
    return '$sign$currencySymbol$wholeStr.$paisaStr';
  }

  /// Applies a rate expressed in basis points ([bps], where `100` bps = `1%`)
  /// to [amountPaisa] using exact integer math.
  ///
  /// Useful for arhat (commission), dami, market fee, tax, and discounts.
  static int applyBasisPoints(
    int amountPaisa,
    int bps, {
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    return roundDivision(
      BigInt.from(amountPaisa) * BigInt.from(bps),
      BigInt.from(bpsDenominator),
      rounding: rounding,
    );
  }

  /// Computes `amountPaisa * numerator / denominator` using exact [BigInt] math.
  static int applyRatio(
    int amountPaisa, {
    required int numerator,
    required int denominator,
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    return roundDivision(
      BigInt.from(amountPaisa) * BigInt.from(numerator),
      BigInt.from(denominator),
      rounding: rounding,
    );
  }

  // ---------------------------------------------------------------------------
  // Weight Conversions (Grams <-> Kg / Mun / Bori)
  // ---------------------------------------------------------------------------

  /// Converts whole kilograms to integer grams.
  static int wholeKgToGrams(int kg) => kg * gramsPerKg;

  /// Parses a kilogram string (up to 3 decimal places, e.g. `"15.250"`) into
  /// integer grams without floating-point arithmetic.
  static int kgStringToGrams(String input) {
    var cleaned = input.trim().replaceAll(',', '');
    if (cleaned.isEmpty) {
      throw FormatException('Empty kilogram value', input);
    }

    var sign = 1;
    if (cleaned.startsWith('-')) {
      sign = -1;
      cleaned = cleaned.substring(1).trim();
    } else if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1).trim();
    }

    final parts = cleaned.split('.');
    if (parts.length > 2) {
      throw FormatException('Multiple decimal points in kg value', input);
    }

    final wholeStr = parts[0].isEmpty ? '0' : parts[0];
    if (!RegExp(r'^\d+$').hasMatch(wholeStr)) {
      throw FormatException('Invalid digits in whole kg part', input);
    }

    var fracGrams = 0;
    if (parts.length == 2 && parts[1].isNotEmpty) {
      final fracStr = parts[1];
      if (!RegExp(r'^\d+$').hasMatch(fracStr)) {
        throw FormatException('Invalid digits in fractional kg part', input);
      }
      if (fracStr.length <= 3) {
        fracGrams = int.parse(fracStr.padRight(3, '0'));
      } else {
        final extra = fracStr.substring(3);
        if (RegExp(r'[1-9]').hasMatch(extra)) {
          throw FormatException(
            'Sub-gram precision (>3 decimal places) is not supported',
            input,
          );
        }
        fracGrams = int.parse(fracStr.substring(0, 3));
      }
    }

    return sign * (int.parse(wholeStr) * gramsPerKg + fracGrams);
  }

  /// Converts a Mun + Kg + Grams weight to total integer grams.
  static int munKgToGrams({
    required int mun,
    int extraKg = 0,
    int extraGrams = 0,
    int gramsPerMun = defaultGramsPerMun,
  }) {
    if (gramsPerMun <= 0) {
      throw ArgumentError.value(gramsPerMun, 'gramsPerMun', 'Must be > 0');
    }
    return (mun * gramsPerMun) + (extraKg * gramsPerKg) + extraGrams;
  }

  /// Converts a Bori count + optional loose grams to total integer grams.
  static int boriToGrams({
    required int boriCount,
    int gramsPerBori = defaultGramsPerBori,
    int looseGrams = 0,
  }) {
    if (gramsPerBori <= 0) {
      throw ArgumentError.value(gramsPerBori, 'gramsPerBori', 'Must be > 0');
    }
    return (boriCount * gramsPerBori) + looseGrams;
  }

  /// Breaks [totalGrams] down into Mun + remaining grams.
  static MunWeight gramsToMunKg(
    int totalGrams, {
    int gramsPerMun = defaultGramsPerMun,
  }) {
    if (gramsPerMun <= 0) {
      throw ArgumentError.value(gramsPerMun, 'gramsPerMun', 'Must be > 0');
    }
    final mun = totalGrams ~/ gramsPerMun;
    final remainderGrams = totalGrams.remainder(gramsPerMun);
    return MunWeight(
      mun: mun,
      remainderGrams: remainderGrams,
      gramsPerMun: gramsPerMun,
    );
  }

  /// Breaks [totalGrams] down into Bori count + loose remaining grams.
  static BoriWeight gramsToBori(
    int totalGrams, {
    int gramsPerBori = defaultGramsPerBori,
  }) {
    if (gramsPerBori <= 0) {
      throw ArgumentError.value(gramsPerBori, 'gramsPerBori', 'Must be > 0');
    }
    final boriCount = totalGrams ~/ gramsPerBori;
    final remainderGrams = totalGrams.remainder(gramsPerBori);
    return BoriWeight(
      boriCount: boriCount,
      remainderGrams: remainderGrams,
      gramsPerBori: gramsPerBori,
    );
  }

  /// Converts whole Mun count directly to whole Kg.
  static int munToWholeKg(int mun, {int kgPerMun = defaultKgPerMun}) {
    if (kgPerMun <= 0) {
      throw ArgumentError.value(kgPerMun, 'kgPerMun', 'Must be > 0');
    }
    return mun * kgPerMun;
  }

  /// Converts whole Bori count directly to whole Kg.
  static int boriToWholeKg(int boriCount, {int kgPerBori = defaultKgPerBori}) {
    if (kgPerBori <= 0) {
      throw ArgumentError.value(kgPerBori, 'kgPerBori', 'Must be > 0');
    }
    return boriCount * kgPerBori;
  }

  /// Computes net weight in grams after subtracting bardaana/bag tare and any
  /// extra tare deduction (e.g. moisture/kanta deduction).
  static int calculateNetWeightGrams({
    required int grossWeightGrams,
    int boriCount = 0,
    int tareGramsPerBori = 0,
    int extraTareGrams = 0,
  }) {
    if (boriCount < 0) {
      throw ArgumentError.value(boriCount, 'boriCount', 'Must be >= 0');
    }
    if (tareGramsPerBori < 0) {
      throw ArgumentError.value(
        tareGramsPerBori,
        'tareGramsPerBori',
        'Must be >= 0',
      );
    }
    if (extraTareGrams < 0) {
      throw ArgumentError.value(
        extraTareGrams,
        'extraTareGrams',
        'Must be >= 0',
      );
    }
    return grossWeightGrams - (boriCount * tareGramsPerBori) - extraTareGrams;
  }

  /// Formats [grams] as a kilogram decimal string without unit (e.g. `"15.5"`).
  static String formatGramsNumber(int grams, {bool trimTrailingZeros = true}) {
    final isNegative = grams < 0;
    final absGrams = grams.abs();
    final wholeKg = absGrams ~/ gramsPerKg;
    final remGrams = absGrams % gramsPerKg;
    final sign = isNegative ? '-' : '';

    if (remGrams == 0 && trimTrailingZeros) {
      return '$sign$wholeKg';
    }
    var fracStr = remGrams.toString().padLeft(3, '0');
    if (trimTrailingZeros) {
      fracStr = fracStr.replaceFirst(RegExp(r'0+$'), '');
    }
    return '$sign$wholeKg.$fracStr';
  }

  /// Formats [grams] as a kilogram string with `"Kg"` suffix.
  static String formatGramsAsKg(int grams, {bool trimTrailingZeros = true}) {
    return '${formatGramsNumber(grams, trimTrailingZeros: trimTrailingZeros)} Kg';
  }

  // ---------------------------------------------------------------------------
  // Mandi Valuation (Rate × Weight -> Integer Paisa)
  // ---------------------------------------------------------------------------

  /// Computes total amount in integer paisa for [weightGrams] priced at
  /// [ratePerMunPaisa] (rate per 40 Kg / [gramsPerMun]).
  static int amountFromPerMunRate({
    required int weightGrams,
    required int ratePerMunPaisa,
    int gramsPerMun = defaultGramsPerMun,
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    if (gramsPerMun <= 0) {
      throw ArgumentError.value(gramsPerMun, 'gramsPerMun', 'Must be > 0');
    }
    return roundDivision(
      BigInt.from(weightGrams) * BigInt.from(ratePerMunPaisa),
      BigInt.from(gramsPerMun),
      rounding: rounding,
    );
  }

  /// Computes total amount in integer paisa for [weightGrams] priced at
  /// [ratePerKgPaisa].
  static int amountFromPerKgRate({
    required int weightGrams,
    required int ratePerKgPaisa,
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    return roundDivision(
      BigInt.from(weightGrams) * BigInt.from(ratePerKgPaisa),
      BigInt.from(gramsPerKg),
      rounding: rounding,
    );
  }

  /// Computes total amount in integer paisa for [weightGrams] priced at
  /// [ratePerBoriPaisa] where 1 Bori = [gramsPerBori].
  static int amountFromPerBoriRate({
    required int weightGrams,
    required int ratePerBoriPaisa,
    int gramsPerBori = defaultGramsPerBori,
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    if (gramsPerBori <= 0) {
      throw ArgumentError.value(gramsPerBori, 'gramsPerBori', 'Must be > 0');
    }
    return roundDivision(
      BigInt.from(weightGrams) * BigInt.from(ratePerBoriPaisa),
      BigInt.from(gramsPerBori),
      rounding: rounding,
    );
  }

  /// Converts a per-Kg rate (in paisa) to a per-Mun rate (in paisa).
  static int perKgRateToPerMunRate(
    int ratePerKgPaisa, {
    int kgPerMun = defaultKgPerMun,
  }) {
    if (kgPerMun <= 0) {
      throw ArgumentError.value(kgPerMun, 'kgPerMun', 'Must be > 0');
    }
    return ratePerKgPaisa * kgPerMun;
  }

  /// Converts a per-Mun rate (in paisa) to a per-Kg rate (in paisa).
  static int perMunRateToPerKgRate(
    int ratePerMunPaisa, {
    int kgPerMun = defaultKgPerMun,
    RoundingMode rounding = RoundingMode.halfUp,
  }) {
    if (kgPerMun <= 0) {
      throw ArgumentError.value(kgPerMun, 'kgPerMun', 'Must be > 0');
    }
    return roundDivision(
      BigInt.from(ratePerMunPaisa),
      BigInt.from(kgPerMun),
      rounding: rounding,
    );
  }

  static String _groupStandard(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  static String _groupSouthAsian(String digits) {
    if (digits.length <= 3) return digits;
    final lastThree = digits.substring(digits.length - 3);
    final rest = digits.substring(0, digits.length - 3);
    final buffer = StringBuffer();
    for (var i = 0; i < rest.length; i++) {
      final remaining = rest.length - i;
      if (i > 0 && remaining % 2 == 0) {
        buffer.write(',');
      }
      buffer.write(rest[i]);
    }
    buffer
      ..write(',')
      ..write(lastThree);
    return buffer.toString();
  }
}
