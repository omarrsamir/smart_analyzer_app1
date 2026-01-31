class ApiService {
  Future<Map<String, dynamic>?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    // Mock API
    if (email == "admin@test.com" && password == "123456") {
      return {
        'id': 1,
        'name': 'Admin User',
        'email': 'admin@test.com',
      };
    }
    return null;
  }
}
