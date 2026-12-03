import 'package:flutter_test/flutter_test.dart';
import 'package:zeta_idle/services/cloud_save_repository.dart';
import 'package:zeta_idle/services/store_catalog.dart';

CloudSave _cloud({
  int revision = 1,
  int pending = 0,
  int updatedAtMs = 1000,
  String json = '{"hero":{"level":1}}',
}) =>
    CloudSave(
      saveJson: json,
      saveRevision: revision,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAtMs),
      platform: 'web',
      schemaVersion: kCloudSchemaVersion,
      progressionSummary: const {},
      pendingZCoins: pending,
      zcoinsBalance: 0,
      unlockedBundles: const [],
      verifiedPurchases: const [],
    );

void main() {
  group('resolveConflict', () {
    test('no cloud → use local', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 3, updatedAtMs: 500),
          cloud: null,
        ),
        SaveConflictResolution.useLocal,
      );
    });

    test('no local (fresh install) → use cloud', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: null,
          cloud: _cloud(revision: 2),
        ),
        SaveConflictResolution.useCloud,
      );
    });

    test('equal revisions → none', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 5, updatedAtMs: 2000),
          cloud: _cloud(revision: 5, updatedAtMs: 2000),
        ),
        SaveConflictResolution.none,
      );
    });

    test('cloud strictly ahead + newer clock → use cloud', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 4, updatedAtMs: 1000),
          cloud: _cloud(revision: 7, updatedAtMs: 2000),
        ),
        SaveConflictResolution.useCloud,
      );
    });

    test('local strictly ahead + newer clock → use local', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 9, updatedAtMs: 3000),
          cloud: _cloud(revision: 4, updatedAtMs: 1500),
        ),
        SaveConflictResolution.useLocal,
      );
    });

    test('revisions and clocks disagree (diverged) → prompt', () {
      // Cloud revision higher but LOCAL clock newer → ambiguous.
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 4, updatedAtMs: 9000),
          cloud: _cloud(revision: 7, updatedAtMs: 1000),
        ),
        SaveConflictResolution.prompt,
      );
    });

    test('empty cloud save treated as no cloud → use local', () {
      expect(
        CloudSaveRepository.resolveConflict(
          local: const LocalSaveMeta(saveRevision: 1, updatedAtMs: 10),
          cloud: _cloud(revision: 3, json: ''),
        ),
        SaveConflictResolution.useLocal,
      );
    });
  });

  group('mergePending (idempotency)', () {
    test('credits pending once then clears it', () {
      final r = CloudSaveRepository.mergePending(wallet: 100, pendingZCoins: 550);
      expect(r.wallet, 650);
      expect(r.pending, 0);
    });

    test('re-applying the cleared result adds nothing (idempotent)', () {
      final first = CloudSaveRepository.mergePending(wallet: 100, pendingZCoins: 550);
      final second =
          CloudSaveRepository.mergePending(wallet: first.wallet, pendingZCoins: first.pending);
      expect(second.wallet, 650); // unchanged on the second pass
      expect(second.pending, 0);
    });

    test('zero / negative pending is a no-op', () {
      expect(CloudSaveRepository.mergePending(wallet: 42, pendingZCoins: 0).wallet, 42);
      expect(CloudSaveRepository.mergePending(wallet: 42, pendingZCoins: -5).wallet, 42);
    });
  });

  group('StoreCatalog lookup', () {
    test('known SKUs resolve with correct ZCoin amounts', () {
      expect(StoreCatalog.lookup('crystals_100')?.zcoins, 100);
      expect(StoreCatalog.lookup('crystals_3000')?.zcoins, 3000);
      expect(StoreCatalog.lookup('pack_starter')?.bundleFlags, contains('pack_starter'));
      expect(StoreCatalog.lookup('supporter_adfree')?.bundleFlags, contains('adFree'));
    });

    test('unknown / null SKU is invalid', () {
      expect(StoreCatalog.lookup('nope'), isNull);
      expect(StoreCatalog.isValid('nope'), isFalse);
      expect(StoreCatalog.isValid(null), isFalse);
      expect(StoreCatalog.isValid('crystals_550'), isTrue);
    });

    test('display price formats from cents + currency', () {
      // crystals_550 = 399 cents usd → "$3.99"
      expect(StoreCatalog.lookup('crystals_550')?.displayPrice, r'$3.99');
    });

    test('every ZCoin pack and bundle is a valid catalog entry', () {
      for (final sku in [...StoreCatalog.zcoinPacks, ...StoreCatalog.bundles]) {
        expect(StoreCatalog.isValid(sku.skuId), isTrue);
      }
    });
  });
}
