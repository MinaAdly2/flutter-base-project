import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/network/api_keys.dart';
import 'package:flutter_base_project/flavor_config/base_flavor_config.dart';
import 'package:flutter_base_project/flavor_config/environment_variables_keys.dart';
import 'package:flutter_flavor/flutter_flavor.dart';

class DevelopmentFlavorConfig implements BaseFlavorConfig {
  @override
  void setFlavorConfig() {
    FlavorConfig(
      name: "development",
      color: Colors.red,
      variables: environmentVariables,
    );
  }

  @override
  Map<String, dynamic> get environmentVariables => {
    EnvironmentVariablesKeys.baseUrl.name: ApiKeys.baseUrlDevelopment,
    EnvironmentVariablesKeys.showBlocLog.name: true,
    EnvironmentVariablesKeys.showNetworkLog.name: true,
    EnvironmentVariablesKeys.color.name: Colors.red,
    EnvironmentVariablesKeys.enableRequestsInspector.name: true,
  };
}
