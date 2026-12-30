class RegisterRequest {
  String mobile;
  String password;
  String passwordConfirmation;
  String name;
  String role;

  RegisterRequest({
    required this.mobile,
    required this.password,
    required this.passwordConfirmation,
    required this.name,
    required this.role,
  });
}
