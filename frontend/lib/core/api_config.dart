abstract final class ApiConfig {
  //TODO: I need to edit the above Url later and put the right url
  static const String baseUrl = 'http://localhost:3000';
  //For the Auth feature
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refresh = '/auth/refresh';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';

  static const String initializeFunding = 'wallet/fund/initialize';
}
