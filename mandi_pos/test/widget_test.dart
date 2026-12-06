import 'package:flutter_test/flutter_test.dart';
import 'package:mandi_pos/core/database/app_database.dart';

void main() {
  test('powerSyncSchema defines all seven synced tables', () {
    final tableNames = powerSyncSchema.tables.map((t) => t.name).toSet();
    expect(
      tableNames,
      containsAll(<String>[
        'parties',
        'godowns',
        'commodities',
        'vouchers',
        'voucher_items',
        'stock_movements',
        'ledger_entries',
      ]),
    );
  });
}
