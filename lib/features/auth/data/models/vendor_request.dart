class VendorRequest {
  final String businessName;
  final String businessEmail;
  final String phone;
  final String adminName;
  final String adminEmail;
  final String password;

  VendorRequest({
    required this.businessName,
    required this.businessEmail,
    required this.phone,
    required this.adminName,
    required this.adminEmail,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'businessName': businessName,
      'businessEmail': businessEmail,
      'phone': phone,
      'adminName': adminName,
      'adminEmail': adminEmail,
      'password': password,
    };
  }
}
