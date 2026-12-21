import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yo_stack/core/services/secure_yo_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SecureYoStorage Tests', () {
    setUp(() {
      FlutterSecureStorage.setMockInitialValues({});
    });

    test('default auto delete timer option', () async {
      final storage = SecureYoStorage();
      final timer = await storage.getAutoDeleteTimer();
      expect(timer, 'off');
    });

    test('update auto delete timer', () async {
      final storage = SecureYoStorage();
      await storage.setAutoDeleteTimer('1d');
      final timer = await storage.getAutoDeleteTimer();
      expect(timer, '1d');
    });

    test('save and load items', () async {
      final storage = SecureYoStorage();
      final item = SecureYoItem(
        id: '1',
        text: 'Secret Yo',
        createdAt: DateTime.now(),
      );

      await storage.saveStack([item]);
      final items = await storage.loadStack();

      expect(items.length, 1);
      expect(items.first.text, 'Secret Yo');
    });

    test('auto delete expired items', () async {
      final storage = SecureYoStorage();
      await storage.setAutoDeleteTimer('1d');

      final expiredItem = SecureYoItem(
        id: '1',
        text: 'Old Secret',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      );
      final freshItem = SecureYoItem(
        id: '2',
        text: 'Fresh Secret',
        createdAt: DateTime.now(),
      );

      await storage.saveStack([expiredItem, freshItem]);
      final items = await storage.loadStack();

      expect(items.length, 1);
      expect(items.first.text, 'Fresh Secret');
    });
  });
}
