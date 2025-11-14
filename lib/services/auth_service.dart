class AuthService {
  AuthService._internal();
  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  final Map<String, Map<String, String>> _users = {
    'john_doe': {
      'password': 'password123',
      'name': 'John Doe',
      'email': 'john.doe@example.com',
    },
  };

  bool login(String username, String password) {
    final existingUser = _users[username.trim()];
    if (existingUser == null) {
      return false;
    }
    return existingUser['password'] == password;
  }

  String? register({
    required String name,
    required String username,
    required String password,
    required String gender,
    required String civilStatus,
    required String birthDate,
  }) {
    final normalizedUsername = username.trim();
    if (_users.containsKey(normalizedUsername)) {
      return 'Username already exists';
    }

    _users[normalizedUsername] = {
      'password': password,
      'name': name,
      'gender': gender,
      'civilStatus': civilStatus,
      'birthDate': birthDate,
    };

    return null;
  }
}
