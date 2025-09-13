
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';

class FlavorConfig {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.customer:
        return 'Trip Mate Customer';
      case Flavor.agent:
        return 'Trip Mate Agent';
    }
  }

  static String get role {
    switch (appFlavor) {
      case Flavor.customer:
        return 'customer';
      case Flavor.agent:
        return 'agent';
    }
  }
}
