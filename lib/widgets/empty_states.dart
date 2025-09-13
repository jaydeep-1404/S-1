import 'package:flutter/material.dart';

import '../theme/text_style_helper.dart';
import '../theme/theme_helper.dart';

class EmptyStatesMsg extends StatelessWidget {
  final String? msg;
  const EmptyStatesMsg({super.key, this.msg});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(
      msg ?? "",
      style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
        color: appTheme.colorFF2C3E50,
      ),
    ));
  }
}
