import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class AuthService {
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyCurrentUser = 'currentUser';
  static const String _keyUsers = 'registeredUsers';

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // Get current logged-in user
  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_keyCurrentUser);
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  // Register new user
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String? accountType,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get existing users
      final usersJson = prefs.getString(_keyUsers);
      List<Map<String, dynamic>> users = [];
      if (usersJson != null) {
        users = List<Map<String, dynamic>>.from(json.decode(usersJson));
      }

      // Check if email already exists
      final existingUser = users.firstWhere(
        (u) => u['email'] == email,
        orElse: () => {},
      );

      if (existingUser.isNotEmpty) {
        return {'success': false, 'message': 'Email already registered'};
      }

      // Create new user
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        profileImage: null,
        phoneNumber: null,
      );

      // Save user with password
      users.add({
        ...newUser.toJson(),
        'password': password,
        'accountType': accountType ?? 'Visitor',
      });

      await prefs.setString(_keyUsers, json.encode(users));
      await prefs.setBool(_keyIsLoggedIn, true);
      await prefs.setString(_keyCurrentUser, json.encode(newUser.toJson()));

      return {
        'success': true,
        'message': 'Registration successful',
        'user': newUser,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Registration failed: ${e.toString()}',
      };
    }
  }

  // Login user
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get existing users
      final usersJson = prefs.getString(_keyUsers);
      if (usersJson == null) {
        return {
          'success': false,
          'message': 'No users found. Please register first.',
        };
      }

      List<Map<String, dynamic>> users = List<Map<String, dynamic>>.from(
        json.decode(usersJson),
      );

      // Find user
      final userMap = users.firstWhere(
        (u) => u['email'] == email && u['password'] == password,
        orElse: () => {},
      );

      if (userMap.isEmpty) {
        return {'success': false, 'message': 'Invalid email or password'};
      }

      // Create user object (remove password from user data)
      final userDataMap = Map<String, dynamic>.from(userMap);
      userDataMap.remove('password');
      final user = User.fromJson(userDataMap);

      await prefs.setBool(_keyIsLoggedIn, true);
      await prefs.setString(_keyCurrentUser, json.encode(user.toJson()));

      return {'success': true, 'message': 'Login successful', 'user': user};
    } catch (e) {
      return {'success': false, 'message': 'Login failed: ${e.toString()}'};
    }
  }

  // Logout user
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
    await prefs.remove(_keyCurrentUser);
  }

  // Reset password (for demo purposes)
  Future<Map<String, dynamic>> resetPassword({required String email}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_keyUsers);

      if (usersJson == null) {
        return {'success': false, 'message': 'No users found'};
      }

      List<Map<String, dynamic>> users = List<Map<String, dynamic>>.from(
        json.decode(usersJson),
      );

      final userExists = users.any((u) => u['email'] == email);

      if (userExists) {
        return {
          'success': true,
          'message': 'Password reset link sent to $email',
        };
      } else {
        return {'success': false, 'message': 'Email not found'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Reset failed: ${e.toString()}'};
    }
  }

  // Update user profile
  Future<bool> updateProfile(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyCurrentUser, json.encode(user.toJson()));
      return true;
    } catch (e) {
      return false;
    }
  }
}
