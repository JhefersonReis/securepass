import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:secure_pass/src/pages/vault/data/models/vault_model.dart';
import 'package:secure_pass/src/pages/vault/presentation/controllers/vault_controller.dart';
import 'package:secure_pass/src/pages/vault/presentation/views/vault_view.dart';
import 'package:secure_pass/src/pages/vault/presentation/widgets/locked_vault_content.dart';
import 'package:secure_pass/src/pages/vault/presentation/widgets/unlocked_vault_content.dart';

class MockVaultController extends GetxController with Mock implements VaultController {
  @override
  final RxBool isLocked = true.obs;
  @override
  final RxList<PasswordGroup> groups = <PasswordGroup>[].obs;
  @override
  final RxBool isLoading = false.obs;
}

void main() {
  late MockVaultController mockController;

  setUp(() {
    mockController = MockVaultController();
    Get.put<VaultController>(mockController);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('shows LockedVaultContent when vault is locked', (WidgetTester tester) async {
    // Arrange
    mockController.isLocked.value = true;

    // Act
    await tester.pumpWidget(
      const GetMaterialApp(
        home: VaultView(),
      ),
    );

    // Assert
    expect(find.byType(LockedVaultContent), findsOneWidget);
    expect(find.byType(UnlockedVaultContent), findsNothing);
  });

  testWidgets('shows UnlockedVaultContent when vault is unlocked', (WidgetTester tester) async {
    // Arrange
    mockController.isLocked.value = false;

    // Act
    await tester.pumpWidget(
      const GetMaterialApp(
        home: VaultView(),
      ),
    );

    // Assert
    expect(find.byType(UnlockedVaultContent), findsOneWidget);
    expect(find.byType(LockedVaultContent), findsNothing);
  });
}
