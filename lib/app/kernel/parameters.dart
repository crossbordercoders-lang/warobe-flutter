///
/// [Environment]
///
enum Environment {
  /// Development Environment
  development,

  /// Production Environment
  production,

  /// test Environment
  test,
}

///
/// [Parameters]
///
class Parameters {
  /// App Name
  final String? appName;

  /// Server url
  final String? serverUrl;

  final String? privacyUrl;

  final String? aboutUsUrl;

  final String? keysUrl;

  ///
  /// Current flavor
  ///
  final Environment environement;

  ///
  /// Constructor
  ///
  const Parameters({
    this.appName,
    required this.environement,
    this.serverUrl,
    this.privacyUrl,
    this.aboutUsUrl,
    this.keysUrl,
  });

  ///
  /// Check if it's debug
  ///
  bool get isDebug => environement == Environment.test;

  ///
  /// Get environement as string
  ///
  String get env => environement.toString().split('.').last;
}
