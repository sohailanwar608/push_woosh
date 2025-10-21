enum Flavor{
  dev,
  prod,
  stag,
}

class FlavorConfig {
  final Flavor flavor;
  final String baseUrl;
  final String name;

  static late final FlavorConfig instance;

  FlavorConfig._({
    required this.flavor,
    required this.baseUrl,
    required this.name,
  });

  factory FlavorConfig({
    required Flavor flavor,
    required String baseUrl,
    required String name,
  }) {
    instance = FlavorConfig._(
      flavor: flavor,
      baseUrl: baseUrl,
      name: name,
    );
    return instance;
  }

  static bool isProduction() => instance.flavor == Flavor.prod;
  static bool isDevelopment() => instance.flavor == Flavor.dev;
  static bool isStaging() => instance.flavor == Flavor.stag;
}