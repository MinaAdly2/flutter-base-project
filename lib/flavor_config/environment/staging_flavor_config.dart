import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/network/api_keys.dart';
import 'package:flutter_base_project/flavor_config/base_flavor_config.dart';
import 'package:flutter_base_project/flavor_config/environment_variables_keys.dart';
import 'package:flutter_flavor/flutter_flavor.dart';

class StagingFlavorConfig implements BaseFlavorConfig {
  @override
  void setFlavorConfig() {
    FlavorConfig(
      name: "staging",
      color: Colors.yellow,
      variables: environmentVariables,
    );
  }

  @override
  Map<String, dynamic> get environmentVariables => {
    EnvironmentVariablesKeys.baseUrl.name: ApiKeys.baseUrlStaging,
    EnvironmentVariablesKeys.showBlocLog.name: true,
    EnvironmentVariablesKeys.showNetworkLog.name: true,
    EnvironmentVariablesKeys.color.name: Colors.yellow,
    EnvironmentVariablesKeys.enableRequestsInspector.name: true,
  };
}
