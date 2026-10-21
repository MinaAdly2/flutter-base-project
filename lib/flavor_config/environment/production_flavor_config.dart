import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/network/api_keys.dart';
import 'package:flutter_base_project/flavor_config/base_flavor_config.dart';
import 'package:flutter_base_project/flavor_config/environment_variables_keys.dart';
import 'package:flutter_flavor/flutter_flavor.dart';

class ProductionFlavorConfig implements BaseFlavorConfig {
  @override
  void setFlavorConfig() {
    FlavorConfig(
      name: "production",
      color: Colors.green,
      variables: environmentVariables,
    );
  }

  @override
  Map<String, dynamic> get environmentVariables => {
    EnvironmentVariablesKeys.baseUrl.name: ApiKeys.baseUrlProduction,
    EnvironmentVariablesKeys.showBlocLog.name: false,
    EnvironmentVariablesKeys.showNetworkLog.name: false,
    EnvironmentVariablesKeys.color.name: Colors.green,
    EnvironmentVariablesKeys.enableRequestsInspector.name: false,
  };
}
