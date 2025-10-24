class UserData {
  static final List<Map<String, String>> _users = [];

  static void addUser(String name, String email, String password) {
    _users.add({'name': name, 'email': email, 'password': password});
  }

  static Map<String, String>? getUser(String email, String password) {
    try {
      return _users.firstWhere(
            (u) => u['email'] == email && u['password'] == password,
      );
    } catch (e) {
      return null;
    }
  }

  static bool emailExists(String email) {
    return _users.any((u) => u['email'] == email);
  }
}
