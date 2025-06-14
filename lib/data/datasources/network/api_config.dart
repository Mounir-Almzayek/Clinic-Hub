class APIConfig {
  static const String host =
      "clininc-system.vercel.app/api";

  static String get baseUrl => "https://$host";
  static String get appAPI => "$baseUrl/api";
}
