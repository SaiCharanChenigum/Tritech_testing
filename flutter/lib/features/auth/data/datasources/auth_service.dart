class AuthService {
  Future<void> signup(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
