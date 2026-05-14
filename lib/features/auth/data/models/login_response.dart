class LoginResponse {
  final String accessToken;
  final String refreshToken;
  final String accountType;

  LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.accountType,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return LoginResponse(
      accessToken: data['accessToken'] ?? '',
      refreshToken: data['refreshToken'] ?? '',
      accountType: data['accountType'] ?? '',
    );
  }
}
