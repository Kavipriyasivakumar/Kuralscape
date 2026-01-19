import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../services/local_storage_service.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final DatabaseService _databaseService = DatabaseService();
  final LocalStorageService _localStorageService = LocalStorageService();

  User? _user;
  UserModel? _userModel;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  User? get user => _user;
  UserModel? get userModel => _userModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  // Initialize auth state
  Future<void> initializeAuth() async {
    _setLoading(true);
    
    try {
      // Listen to auth state changes
      _authService.authStateChanges.listen((User? user) async {
        _user = user;
        
        if (user != null) {
          // User is signed in, get user model
          await _loadUserModel(user.uid);
          await _localStorageService.saveLoginState(true);
          await _localStorageService.saveUserId(user.uid);
        } else {
          // User is signed out
          _userModel = null;
          await _localStorageService.clearUserSession();
        }
        
        notifyListeners();
      });

      // Check if user was previously logged in
      final isLoggedIn = _localStorageService.getLoginState();
      if (isLoggedIn) {
        _user = _authService.currentUser;
        if (_user != null) {
          await _loadUserModel(_user!.uid);
        }
      }
    } catch (e) {
      _setError('Failed to initialize authentication: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // Sign up
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final userCredential = await _authService.signUpWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );

      if (userCredential?.user != null) {
        _user = userCredential!.user;
        await _loadUserModel(_user!.uid);
        await _localStorageService.saveLoginState(true);
        await _localStorageService.saveUserId(_user!.uid);
        return true;
      }
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Sign in
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final userCredential = await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential?.user != null) {
        _user = userCredential!.user;
        await _loadUserModel(_user!.uid);
        await _localStorageService.saveLoginState(true);
        await _localStorageService.saveUserId(_user!.uid);
        return true;
      }
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Sign out
  Future<void> signOut() async {
    _setLoading(true);

    try {
      await _authService.signOut();
      _user = null;
      _userModel = null;
      await _localStorageService.clearUserSession();
    } catch (e) {
      _setError('Failed to sign out: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // Reset password
  Future<bool> resetPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.resetPassword(email);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? bio,
    String? profileImageUrl,
  }) async {
    if (_userModel == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final updatedUser = _userModel!.copyWith(
        name: name,
        bio: bio,
        profileImageUrl: profileImageUrl,
      );

      await _databaseService.updateUserProfile(updatedUser);
      _userModel = updatedUser;
      
      // Update display name in Firebase Auth if name changed
      if (name != null && _user != null) {
        await _user!.updateDisplayName(name);
      }

      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update profile: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update preferences
  Future<bool> updatePreferences(UserPreferences preferences) async {
    if (_userModel == null) return false;

    try {
      final updatedUser = _userModel!.copyWith(preferences: preferences);
      await _databaseService.updateUserProfile(updatedUser);
      _userModel = updatedUser;

      // Save to local storage
      await _localStorageService.saveTheme(preferences.theme);
      await _localStorageService.saveLanguage(preferences.language);
      await _localStorageService.saveNotificationSettings(preferences.notificationsEnabled);

      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update preferences: ${e.toString()}');
      return false;
    }
  }

  // Delete account
  Future<bool> deleteAccount() async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.deleteAccount();
      _user = null;
      _userModel = null;
      await _localStorageService.clearAllData();
      return true;
    } catch (e) {
      _setError('Failed to delete account: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Send email verification
  Future<bool> sendEmailVerification() async {
    try {
      await _authService.sendEmailVerification();
      return true;
    } catch (e) {
      _setError('Failed to send verification email: ${e.toString()}');
      return false;
    }
  }

  // Check email verification status
  Future<void> checkEmailVerification() async {
    if (_user != null) {
      await _authService.reloadUser();
      notifyListeners();
    }
  }

  // Load user model from database
  Future<void> _loadUserModel(String uid) async {
    try {
      _userModel = await _databaseService.getUserProfile(uid);
      
      if (_userModel != null) {
        // Cache user data locally
        await _localStorageService.saveUserStats(_userModel!.toMap());
      }
    } catch (e) {
      _setError('Failed to load user profile: ${e.toString()}');
    }
  }

  // Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Get user stream for real-time updates
  Stream<UserModel?> getUserStream() {
    return _databaseService.getCurrentUserStream();
  }

  // Refresh user data
  Future<void> refreshUserData() async {
    if (_user != null) {
      await _loadUserModel(_user!.uid);
    }
  }
}