import 'support_option_model.dart';

class SupportHelpCenterModel {
  List<SupportOptionModel>? supportOptions;

  SupportHelpCenterModel({
    this.supportOptions,
  }) {
    supportOptions = supportOptions ?? [];
  }
}
