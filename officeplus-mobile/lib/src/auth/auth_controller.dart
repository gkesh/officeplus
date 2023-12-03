import 'package:officeplus/src/auth/auth_service.dart';

import '../models/user.dart';

class AuthController {
  AuthController(this._authService);

  final AuthService _authService;

  Future<bool> testConnection() => _authService.testConnection();
  Future<User> login(String phone, String password) => _authService.login(phone, password);
  Future<User> refresh() => _authService.refresh();
  Future<void> logout() => _authService.logout();
  Future<User> register(User user) => _authService.register(user);
  Future<User?> auth() => _authService.auth();
  Future<Duration?> tokenExpiryDuration() => _authService.tokenExpiryDuration();
  Future<bool?> verifyOtp(int id, String otp) => _authService.verifyOtp(id, otp);
}