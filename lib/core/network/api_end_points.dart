// lib/core/network/api_endpoints.dart
class ApiEndpoints {
  // Base URL
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = '/api/v1';

  // Auth Endpoints
  static const String login = '$apiVersion/auth/login';
  static const String register = '$apiVersion/auth/register';
  static const String logout = '$apiVersion/auth/logout';
  static const String refreshToken = '$apiVersion/auth/refresh';
  static const String forgotPassword = '$apiVersion/auth/forgot-password';

  // User Endpoints
  static const String userProfile = '$apiVersion/user/profile';
  static const String updateProfile = '$apiVersion/user/update';
  static const String changePassword = '$apiVersion/user/change-password';

  // Feature Endpoints
  static const String getFeatures = '$apiVersion/features';
  static const String getFeatureById = '$apiVersion/features/:id';
  static const String createFeature = '$apiVersion/features';
  static const String updateFeature = '$apiVersion/features/:id';
  static const String deleteFeature = '$apiVersion/features/:id';
}
