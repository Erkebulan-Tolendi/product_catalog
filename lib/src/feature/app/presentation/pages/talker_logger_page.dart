import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/utils/talker_logger_util.dart';
import 'package:talker_flutter/talker_flutter.dart';

@RoutePage()
class TalkerLoggerPage extends StatelessWidget {
  const TalkerLoggerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TalkerScreen(
      appBarTitle: 'Logs',
      talker: TalkerLoggerUtil.talker,
      theme: TalkerLoggerUtil.theme,
    );
  }
}
