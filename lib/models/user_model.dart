class AppUser {
  String name;
  String email;
  String phone;
  bool verified;
  AppUser({
    required this.name,
    required this.email,
    required this.phone,
    this.verified = false,
  });
}
