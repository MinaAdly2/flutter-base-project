import 'package:flutter/material.dart';
import 'package:flutter_base_project/flavor_config/env_enum.dart';
import 'package:flutter_base_project/flavor_config/environment_variables_keys.dart';
import 'package:flutter_flavor/flutter_flavor.dart';

class AppConfigUtils {
  const AppConfigUtils._();

  static FlavorConfig get flavorConfigInstance => FlavorConfig.instance;

  static Environment get environment {
    switch (flavorConfigInstance.name) {
      case "development":
        return Environment.development;
      case "staging":
        return Environment.staging;
      case "production":
        return Environment.production;
      default:
        return Environment.development;
    }
  }

  static String get baseUrl =>
      flavorConfigInstance.variables[EnvironmentVariablesKeys.baseUrl.name];

  static bool get showBlocLog =>
      flavorConfigInstance.variables[EnvironmentVariablesKeys.showBlocLog.name];

  static bool get showNetworkLog => flavorConfigInstance
      .variables[EnvironmentVariablesKeys.showNetworkLog.name];

  static Color get color =>
      flavorConfigInstance.variables[EnvironmentVariablesKeys.color.name];

  static bool get enableRequestsInspector => flavorConfigInstance
      .variables[EnvironmentVariablesKeys.enableRequestsInspector.name];

  static bool get onProduction => environment == Environment.production;

  static bool get onStaging => environment == Environment.staging;

  static bool get onDevelopment => environment == Environment.development;
}
