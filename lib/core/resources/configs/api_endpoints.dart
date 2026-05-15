class ApiEndpoints {
  static const String login = '/api/v1/auth/login';
  static const String registerCustomer = '/api/v1/auth/register/customer';
  static const String registerVendor = '/api/v1/auth/register/vendor';
  static const String verifyOtp = '/api/v1/auth/verify-otp';
  static const String resendOtp = '/api/v1/auth/resend-otp';
  static const String refreshToken = '/api/v1/auth/refresh-token';

  static const String products = '/api/v1/products';
  static const String categories = '/api/v1/categories';
  static const String vendorProducts = '/api/v1/vendor/products';
  static const String vendorOrderItems = '/api/v1/vendor/order-items';
  static const String cart = '/api/v1/cart';
  static const String addToCart = '/api/v1/cart/add';
  static const String checkoutCart = '/api/v1/cart/checkout';
  static const String cartItems = '/api/v1/cart/items';
  static const String userProfile = '/api/v1/users/profile';
  static const String orders = '/api/v1/orders';
  
  static const String vendorEarnings = '/api/v1/vendor/earnings';
  static const String vendorPayouts = '/api/v1/vendor/payouts';
  static const String vendorRevenueReport = '/api/v1/vendor/revenue-report';
  static const String vendorProfile = '/api/v1/vendor/profile';
  static const String vendorInvite = '/api/v1/vendor/invite';

  static const String adminApproveVendor = '/api/v1/admin/vendors/approve';
  static const String adminSuspendVendor = '/api/v1/admin/vendors/suspend';
  static const String adminAllVendors = '/api/v1/admin/vendors/all';
  static const String adminOverdueOrders = '/api/v1/admin/orders/overdue';
  static const String adminCategories = '/api/v1/admin/categories';
}
