import 'package:flutter_test/flutter_test.dart';
import 'package:simer/models/enums.dart';
import 'package:simer/models/feature_set.dart';
import 'package:simer/models/json_utils.dart';
import 'package:simer/models/sim_card.dart';
import 'package:simer/models/tag.dart';

Map<String, dynamic> _legacyCard(String status) => {
  'uuid': 'legacy-$status',
  'type': 'esim',
  'status': status,
  'carrierName': 'Three',
  'countryCode': 'HK',
  'validityType': 'rolling',
  'rollingDays': 180,
  'lastUsedDate': '2026-09-19T21:15:30.123',
  'cardColor': 0xFFE5007D,
  'photoPath': '/data/user/0/old/photo.jpg',
  'createdAt': '2026-09-01T10:00:00.000',
  'updatedAt': '2026-10-01T10:00:00.000',
};

void main() {
  test('当前格式往返保持一致', () {
    final original = SimCard(
      uuid: 'roundtrip',
      cardColor: 0xFF34C759,
      type: SimType.esim,
      activationStatus: ActivationStatus.inactive,
      archivedAt: DateTime.utc(2026, 11, 1, 8),
      carrierName: 'giffgaff',
      carrierCode: 'giffgaff',
      countryCode: 'GB',
      phoneNumbers: ['+447123456789'],
      validityType: ValidityType.rolling,
      rollingDays: 180,
      lastUsedDate: DateTime(2026, 10, 1),
      features: FeatureSet({
        Feature.wifiCalling: const FeatureItem(supported: true, note: 'EE 网络'),
      }),
      tagIds: [3],
    );

    final restored = SimCard.fromJson(original.toJson());
    expect(restored.uuid, original.uuid);
    expect(restored.activationStatus, ActivationStatus.inactive);
    expect(restored.archivedAt, DateTime.utc(2026, 11, 1, 8));
    expect(restored.lastUsedDate, DateTime(2026, 10, 1));
    expect(restored.phoneNumbers, original.phoneNumbers);
    expect(restored.tagIds, [3]);
    expect(restored.features[Feature.wifiCalling].note, 'EE 网络');
    expect(original.toJson()['lastUsedDate'], '2026-10-01');
  });

  group('SIMer 1.0 旧格式', () {
    test('expired 不再是存储状态：转为激活，过期由日期计算', () {
      final card = SimCard.fromJson(_legacyCard('expired'));
      expect(card.activationStatus, ActivationStatus.active);
      expect(card.isArchived, isFalse);
    });

    test('archived 转为归档时间，激活状态按未激活处理', () {
      final card = SimCard.fromJson(_legacyCard('archived'));
      expect(card.isArchived, isTrue);
      expect(
        card.archivedAt,
        DateTime.parse('2026-10-01T10:00:00.000').toUtc(),
      );
      expect(card.activationStatus, ActivationStatus.inactive);
    });

    test('带时刻的旧日期取其日历日', () {
      final card = SimCard.fromJson(_legacyCard('active'));
      expect(card.lastUsedDate, DateTime(2026, 9, 19));
    });
  });

  test('ICCID 每 4 位分组显示', () {
    final card = SimCard(
      uuid: 'iccid',
      carrierName: '中国移动',
      countryCode: 'CN',
      cardColor: 0xFF0054A6,
      iccid: '89860012345678901234',
    );
    expect(card.formattedIccid, '8986 0012 3456 7890 1234');
  });

  test('损坏的功能 JSON 不会抛错', () {
    expect(FeatureSet.fromJsonString('{broken').supportedCount, 0);
    expect(
      FeatureSet.fromJsonString('{"voice":{"supported":"yes"}}').supportedCount,
      0,
    );
  });

  test('单项功能损坏时保留其余功能和备注', () {
    final features = FeatureSet.fromJsonString(
      '{"voice":{"supported":"yes"},"sms":{"supported":true,"note":"保号"}}',
    );
    expect(features[Feature.voice].supported, isFalse);
    expect(features[Feature.sms].supported, isTrue);
    expect(features[Feature.sms].note, '保号');
  });

  test('功能备注可以清除', () {
    const item = FeatureItem(supported: true, note: 'a');
    expect(item.copyWith(note: null).note, isNull);
    expect(item.copyWith(supported: false).note, 'a');
  });

  test('无法识别的枚举和非法日期视为记录损坏', () {
    expect(
      () => SimCard.fromJson({
        'uuid': 'u',
        'carrierName': 'X',
        'validityType': 'rollingg',
      }),
      throwsA(
        isA<JsonFieldException>().having(
          (e) => e.problem,
          'problem',
          JsonFieldProblem.invalidValue,
        ),
      ),
    );
    expect(
      () => SimCard.fromJson({
        'uuid': 'u',
        'carrierName': 'X',
        'expirationDate': '2026-02-31',
      }),
      throwsA(
        isA<JsonFieldException>().having(
          (e) => e.problem,
          'problem',
          JsonFieldProblem.invalidDate,
        ),
      ),
    );
  });

  test('超出表单范围的天数不会丢弃整张卡', () {
    final rolling = SimCard.fromJson({
      'uuid': 'u',
      'carrierName': 'X',
      'rollingDays': 0,
    });
    expect(rolling.rollingDays, 0);

    final longCycle = SimCard.fromJson({
      'uuid': 'u',
      'carrierName': 'X',
      'rollingDays': 5000,
    });
    expect(longCycle.rollingDays, 5000);

    expect(
      SimCard.fromJson({
        'uuid': 'u',
        'carrierName': 'X',
        'reminderDaysBefore': -3,
      }).reminderDaysBefore,
      0,
    );
    expect(
      SimCard.fromJson({
        'uuid': 'u',
        'carrierName': 'X',
        'reminderDaysBefore': 400,
      }).reminderDaysBefore,
      365,
    );
  });

  test('未入库的不同标签不相等', () {
    expect(Tag(name: '工作', color: 1) == Tag(name: '旅行', color: 2), isFalse);
    expect(
      Tag(id: 1, name: 'a', color: 1) == Tag(id: 1, name: 'b', color: 2),
      isTrue,
    );
  });
}
