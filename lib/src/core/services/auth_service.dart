import 'package:flutter/services.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;

class AuthService {
  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> isBiometricAvailable() async {
    try {
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate = canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      return canAuthenticate;
    } on PlatformException catch (_) {
      // debugPrint("Erro ao verificar biometria: $e");
      return false;
    }
  }

  Future<bool> authenticate() async {
    try {
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) return false;

      return await auth.authenticate(
        localizedReason: 'auth_localized_reason'.tr,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false, // Allows device credentials (PIN/Pattern/Passcode)
        ),
      );
    } on PlatformException catch (e) {
      // debugPrint("Erro na autenticação: $e");
      if (e.code == auth_error.notAvailable) {
        // Handle not available
        return false;
      }
      return false;
    }
  }
}
