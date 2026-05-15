class AppConfig {
  // Password login wajib sama dengan NIM.
  static const requiredPassword = String.fromEnvironment(
    'NIM_PASSWORD',
    defaultValue: '123230036',
  );
}
