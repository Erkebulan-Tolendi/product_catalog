import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:product_catalog/src/core/presentation/dialog/app_toast.dart';
import 'package:product_catalog/src/feature/app/bloc/app_bloc.dart';
import 'package:product_catalog/src/feature/app/presentation/pages/base.dart';

@RoutePage(name: 'LauncherRoute')
class Launcher extends StatefulWidget {
  const Launcher({super.key});

  @override
  State<Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<Launcher> {
  @override
  void initState()  {
    super.initState();
    FToast().init(context);

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   NotificationService.instance.getDeviceToken(authDao: context.repository.authDao);
    //   NotificationService.instance.setupMessageHandlers(context);
    // });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      listener: (context, state) {
        switch (state) {
          case AppStateInApp():
            BlocProvider.of<AppBloc>(context).add(const AppEventSendDeviceToken());

          case AppStateNotAuthorized():
          case AppStateError():
            AppToast.show('');
          case _:
            break;
        }
      },

      builder: (context, state) => switch (state) {
        AppStateLoading() => const _Scaffold(child: CircularProgressIndicator()),

        AppStateError(message: final message) => _Scaffold(child: Text(message)),

        _ => Base(),
      },
    );
  }
}

class _Scaffold extends StatelessWidget {
  const _Scaffold({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: child)),
  );
}
