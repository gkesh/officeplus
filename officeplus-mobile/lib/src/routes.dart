class Routes {
  // Resource Endpoints
  static const _serverUri = "http://192.168.18.155";
  static const _apiUri = "$_serverUri/api";
  static const locationApi = "$_apiUri/locations";
  static const subscriptionApi = "$_apiUri/subscriptions";
  static const transactionApi = "$_apiUri/transactions";
  static const devicesApi = "$_apiUri/devices";
  static const invoicesApi = "$_apiUri/invoices";
  static const authApi = "$_apiUri/auth";

  // IPaymu Endpoints
  static const ipaymuDirectPaymentApi = "https://sandbox.ipaymu.com/api/v2/payment/direct";

  // File Endpoints
  static const avatarsApi = "$_serverUri/avatars/";
  static const productsApi = "$_serverUri/products/";
}