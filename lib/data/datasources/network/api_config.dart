class APIConfig {
  static const String host = "nerd-back.point-dev.net";
  // static const String apiKey = 'pk.2bf11c9ca2f6f9284a05229be07b1c0f';

  static String get baseUrl => "https://$host";
  static String get appAPI => "$baseUrl/api";
}