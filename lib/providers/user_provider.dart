// lib/providers/user_provider.dart
import 'package:flutter/foundation.dart';

class UserProvider with ChangeNotifier {
  String? _userName;
  String? _userEmail;

  String? get userName => _userName;
  String? get userEmail => _userEmail;

  void setUser(String name, {String? email}) {
    _userName = name;
    _userEmail = email ?? 'user@example.com';
    notifyListeners();
  }

  void logout() {
    _userName = null;
    _userEmail = null;
    notifyListeners();
  }
}