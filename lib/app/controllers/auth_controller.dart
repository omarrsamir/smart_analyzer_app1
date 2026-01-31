import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class AuthController extends GetxController {
  final storage = GetStorage();
  final dbService = DatabaseService();
  final apiService = ApiService();
  
  var isLoggedIn = false.obs;
  var userName = ''.obs;
  var userEmail = ''.obs;
  var userId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    autoLogin();
  }

  /// Hash password using SHA-256
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Validate email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength
  String? _validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Login with API authentication
  Future<void> login(String email, String password) async {
    // Validate inputs
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Email and Password are required');
      return;
    }

    if (!_isValidEmail(email)) {
      Get.snackbar('Error', 'Please enter a valid email address');
      return;
    }

    // Show loading
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      // Call Mock API for authentication
      final user = await apiService.login(email, password);

      Get.back(); // Close loading dialog

      if (user != null) {
        // Login successful
        userId.value = user['id'] as int;
        userName.value = user['name'] as String;
        userEmail.value = user['email'] as String;
        isLoggedIn.value = true;

        // Save session
        storage.write('isLoggedIn', true);
        storage.write('userId', userId.value);
        storage.write('userName', userName.value);
        storage.write('userEmail', userEmail.value);

        // Navigate to dashboard
        Get.offAllNamed(Routes.dashboard);
        Get.snackbar('Success', 'Welcome back, ${userName.value}!');
      } else {
        // Login failed
        Get.snackbar('Error', 'Invalid email or password');
      }
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar('Error', 'An error occurred during login');
    }
  }

  /// Register new user
  Future<void> register(String name, String email, String password) async {
    // Validate inputs
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'All fields are required');
      return;
    }

    if (!_isValidEmail(email)) {
      Get.snackbar('Error', 'Please enter a valid email address');
      return;
    }

    final passwordError = _validatePassword(password);
    if (passwordError != null) {
      Get.snackbar('Error', passwordError);
      return;
    }

    // Show loading
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      // Check if email already exists
      final existingUser = await dbService.getUserByEmail(email);
      if (existingUser != null) {
        Get.back(); // Close loading dialog
        Get.snackbar('Error', 'Email already registered');
        return;
      }

      // Hash password and register user
      final passwordHash = _hashPassword(password);
      final userId = await dbService.registerUser(name, email, passwordHash);

      Get.back(); // Close loading dialog

      if (userId != null) {
        // Registration successful - auto login
        this.userId.value = userId;
        userName.value = name;
        userEmail.value = email;
        isLoggedIn.value = true;

        // Save session
        storage.write('isLoggedIn', true);
        storage.write('userId', userId);
        storage.write('userName', name);
        storage.write('userEmail', email);

        // Navigate to dashboard
        Get.offAllNamed(Routes.dashboard);
        Get.snackbar('Success', 'Account created successfully!');
      } else {
        Get.snackbar('Error', 'Failed to create account');
      }
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar('Error', 'An error occurred during registration');
    }
  }

  /// Logout
  void logout() {
    storage.erase();
    isLoggedIn.value = false;
    userId.value = 0;
    userName.value = '';
    userEmail.value = '';
    Get.offAllNamed(Routes.login);
  }

  /// Auto login from stored session
  void autoLogin() {
    final logged = storage.read('isLoggedIn') ?? false;
    if (logged) {
      userId.value = storage.read('userId') ?? 0;
      userName.value = storage.read('userName') ?? '';
      userEmail.value = storage.read('userEmail') ?? '';
      isLoggedIn.value = true;
    }
  }
}
