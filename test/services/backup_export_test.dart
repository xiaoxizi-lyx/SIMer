import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:simer/models/sim_card.dart';
import 'package:simer/services/backup_codec.dart';
import 'package:simer/services/backup_service.dart';

import '../support/test_db.dart';

void main() {
  final dbs = useTestDatabases();

  test('有卡片无法读取时默认取消导出，允许后只导出其余卡片', () async {
    final db = dbs.open('export');
    await db.insertSimCard(
      SimCard(
        uuid: 'good',
        carrierName: 'KT',
        countryCode: 'KR',
        cardColor: 0xFFED1C24,
      ),
    );
    final raw = await db.database;
    await raw.insert('sim_cards', {
      'uuid': 'bad-types',
      'type': 'physicalSim',
      'activation_status': 'active',
      'carrier_name': 'Broken',
      'country_code': 'CN',
      'validity_type': 'noExpiration',
      'reminder_days_before': 7,
      'features': '{}',
      'card_color': 'red',
      'created_at': DateTime.utc(2026, 1, 1).toIso8601String(),
      'updated_at': DateTime.utc(2026, 1, 1).toIso8601String(),
    });

    await expectLater(
      BackupService.prepareExport(database: db),
      throwsA(
        isA<BackupExportException>().having(
          (e) => e.skippedCards,
          'skippedCards',
          1,
        ),
      ),
    );

    final export = await BackupService.prepareExport(
      database: db,
      allowPartial: true,
    );
    final data = BackupCodec.decode(utf8.decode(export.bytes));
    expect(data.cards.map((c) => c.uuid), ['good']);
  });
}
