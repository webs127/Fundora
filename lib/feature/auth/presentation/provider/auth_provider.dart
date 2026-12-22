import 'package:flutter/widgets.dart';
import 'package:fundora/feature/auth/domain/entities/login_request.dart';
import 'package:fundora/feature/auth/domain/entities/register_request.dart';
import 'package:fundora/feature/auth/domain/entities/user.dart';
import 'package:fundora/feature/auth/domain/usecases/login.dart';
import 'package:fundora/feature/auth/domain/usecases/register.dart';

class AuthProvider with ChangeNotifier {
  final Login _login;
  final Register _register;
  User? user;
  bool isLoading = false;
  String? errorMessage;
  new({required this._login, required this._register});

  Future<bool> registerUser(RegisterRequest request) async {
    errorMessage = null;
    try {
      isLoading = true;
      notifyListeners();
      final res = await _register(request);
      user = res.user;
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

    Future<User?> userLogin(LoginRequest request) async {
    errorMessage = null;
    try {
      isLoading = true;
      notifyListeners();
      final res = await _login(request);
      user = res.user;
      return user;
    } catch (e) {
      errorMessage = e.toString();
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
