class ApiEndpoints {
  const ApiEndpoints._();

  static const baseUrl = 'http://134.199.149.207';

  static const login = '/api/Auth/login';
  static const refresh = '/api/Auth/refresh';
  static const logout = '/api/Auth/logout';
  static const register = '/api/User/Register';
  static const centers = '/api/Center/All';
  static const horsesByCenter = '/api/Horse/Center';
  static const requestToJoin = '/api/User/RequestToJoin';
}
