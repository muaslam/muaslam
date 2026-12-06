import 'package:flutter_test/flutter_test.dart';
import 'package:mandi_pos/core/utils/mandi_math.dart';

void main() {
  group('MandiMath - Paisa & Rupees', () {
    test('rupeesToPaisa parses integers, decimals, commas, and signs', () {
      expect(MandiMath.rupeesToPaisa('0'), 0);
      expect(MandiMath.rupeesToPaisa('1250'), 125000);
      expect(MandiMath.rupeesToPaisa('1,250.5'), 125050);
      expect(MandiMath.rupeesToPaisa('1250.05'), 125005);
      expect(MandiMath.rupeesToPaisa('-Rs. 45.75'), -4575);
      expect(MandiMath.rupeesToPaisa('PKR 99.0000'), 9900);
      expect(MandiMath.rupeesToPaisa('.50'), 50);
    });

    test('rupeesToPaisa rejects invalid or sub-paisa precision inputs', () {
      expect(() => MandiMath.rupeesToPaisa(''), throwsFormatException);
      expect(() => MandiMath.rupeesToPaisa('12.345'), throwsFormatException);
      expect(() => MandiMath.rupeesToPaisa('1.2.3'), throwsFormatException);
      expect(() => MandiMath.rupeesToPaisa('abc'), throwsFormatException);
    });

    test('formatPaisa formats standard and South Asian grouping cleanly', () {
      expect(MandiMath.formatPaisa(125050), 'Rs. 1,250.50');
      expect(MandiMath.formatPaisa(-4505), '-Rs. 45.05');
      expect(
        MandiMath.formatPaisa(12500000, southAsianGrouping: true),
        'Rs. 1,25,000.00',
      );
      expect(
        MandiMath.formatPaisa(50000, includeDecimals: false),
        'Rs. 500',
      );
    });

    test('applyBasisPoints computes exact commission without float drift', () {
      // 2.50% (250 bps) on Rs. 10,000.00 (1,000,000 paisa) = Rs. 250.00 (25,000 paisa)
      expect(MandiMath.applyBasisPoints(1000000, 250), 25000);
      // 1.50% (150 bps) on Rs. 33.00 (3,300 paisa) = 49.5 paisa -> 50 paisa halfUp
      expect(MandiMath.applyBasisPoints(3300, 150), 50);
      expect(
        MandiMath.applyBasisPoints(3300, 150, rounding: RoundingMode.floor),
        49,
      );
    });
  });

  group('MandiMath - Mun / Bori / Kg conversions', () {
    test('munKgToGrams and gramsToMunKg round-trip accurately', () {
      // 2 Mun 15.250 Kg = 2 * 40,000 + 15,250 = 95,250 g
      final grams = MandiMath.munKgToGrams(
        mun: 2,
        extraKg: 15,
        extraGrams: 250,
      );
      expect(grams, 95250);

      final munWeight = MandiMath.gramsToMunKg(grams);
      expect(munWeight.mun, 2);
      expect(munWeight.remainderGrams, 15250);
      expect(munWeight.remainderWholeKg, 15);
      expect(munWeight.remainderExtraGrams, 250);
      expect(munWeight.format(), '2 Mun 15.25 Kg');
      expect(munWeight.format(compact: true), '2-15.25');
    });

    test('kgStringToGrams parses fractional kg safely', () {
      expect(MandiMath.kgStringToGrams('40'), 40000);
      expect(MandiMath.kgStringToGrams('15.5'), 15500);
      expect(MandiMath.kgStringToGrams('0.075'), 75);
      expect(() => MandiMath.kgStringToGrams('1.2345'), throwsFormatException);
    });

    test('boriToGrams and gramsToBori support variable bag sizes', () {
      // 4 Borian of 50 Kg + 12.5 Kg loose = 212,500 g
      final grams = MandiMath.boriToGrams(
        boriCount: 4,
        gramsPerBori: 50000,
        looseGrams: 12500,
      );
      expect(grams, 212500);

      final boriWeight = MandiMath.gramsToBori(grams, gramsPerBori: 50000);
      expect(boriWeight.boriCount, 4);
      expect(boriWeight.remainderGrams, 12500);
      expect(boriWeight.format(), '4 Bori + 12.5 Kg');
    });

    test('calculateNetWeightGrams deducts bori tare and extra tare', () {
      // 10 boris, 500g tare per bori = 5,000g; plus 1,000g moisture deduction
      final net = MandiMath.calculateNetWeightGrams(
        grossWeightGrams: 506000,
        boriCount: 10,
        tareGramsPerBori: 500,
        extraTareGrams: 1000,
      );
      expect(net, 500000);
    });

    test('amountFromPerMunRate computes exact paisa for large weights', () {
      // 100 Mun (4,000,000 g) at Rs. 4,250.00 / Mun (425,000 paisa)
      // = Rs. 425,000.00 (42,500,000 paisa)
      final total = MandiMath.amountFromPerMunRate(
        weightGrams: 4000000,
        ratePerMunPaisa: 425000,
      );
      expect(total, 42500000);

      // 1 Mun 20 Kg (60,000 g = 1.5 Mun) at Rs. 3,000 / Mun = Rs. 4,500 (450,000 paisa)
      final partial = MandiMath.amountFromPerMunRate(
        weightGrams: 60000,
        ratePerMunPaisa: 300000,
      );
      expect(partial, 450000);
    });
  });
}
