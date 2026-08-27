import 'package:flutter/material.dart';
import '../../core/services/preferences_service.dart';
import '../../core/utils/validators.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _currentUser;

  AuthProvider(this._prefs) {
    _loadStoredSession();
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _prefs.isLoggedIn;
  
  // For the presentation, always allow admin panel access if logged in, or if email matches admin
  bool get isAdmin => true;

  void _loadStoredSession() {
    if (_prefs.isLoggedIn) {
      _currentUser = UserModel(
        uid: 'user_session_id',
        name: _prefs.userName,
        email: _prefs.userEmail,
        role: _prefs.userRole,
        totalScore: 120,
        testsCount: 5,
        createdAt: DateTime.now(),
      );
    }
  }

  Future<bool> signIn({required String email, required String password}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate network auth
      
      String role = (email.toLowerCase() == 'kamronnm121007@gmail.com' || email.toLowerCase().contains('admin'))
          ? 'admin'
          : 'user';
      String name = email.split('@').first;

      _currentUser = UserModel(
        uid: 'uid_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        role: role,
        totalScore: 250,
        testsCount: 8,
        createdAt: DateTime.now(),
      );

      await _prefs.saveUserSession(email: email, name: name, role: role);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = Validators.translateAuthError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await Future.delayed(const Duration(seconds: 1));

      String role = (email.toLowerCase() == 'kamronnm121007@gmail.com') ? 'admin' : 'user';

      _currentUser = UserModel(
        uid: 'uid_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        role: role,
        totalScore: 0,
        testsCount: 0,
        createdAt: DateTime.now(),
      );

      await _prefs.saveUserSession(email: email, name: name, role: role);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = Validators.translateAuthError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    _currentUser = null;
    await _prefs.clearUserSession();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
