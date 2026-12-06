import 'package:flutter_test/flutter_test.dart';
import 'package:mandi_pos/core/database/app_database.dart';

void main() {
  test('powerSyncSchema defines all twelve synced tables', () {
    final tableNames = powerSyncSchema.tables.map((t) => t.name).toSet();
    expect(
      tableNames,
      containsAll(<String>[
        'parties',
        'godowns',
        'commodities',
        'product_packings',
        'vouchers',
        'voucher_items',
        'stock_movements',
        'ledger_entries',
        'invoices',
        'invoice_items',
        'khata_entries',
        'bardana_movements',
      ]),
    );
  });
}
