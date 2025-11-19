// import 'package:auto_route/auto_route.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:product_catalog/src/feature/app/bloc/app_bloc.dart';
// import 'package:product_catalog/src/feature/app/router/app_router.dart';

// class AuthGuard extends AutoRouteGuard {
//   @override
//   void onNavigation(NavigationResolver resolver, StackRouter router) {
//     final state = router.navigatorKey.currentContext!.read<AppBloc>().state;
//     if (state is AppStateInApp) {
//       resolver.next();
//     } else {
//       router.push(AuthFlowWrapperRoute(onLoginComplete: () => resolver.next()));
//     }
//   }
// }
