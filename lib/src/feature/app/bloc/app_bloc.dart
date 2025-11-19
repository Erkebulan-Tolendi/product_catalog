import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:product_catalog/src/core/rest_client/src/exception/rest_client_exception.dart';
import 'package:product_catalog/src/core/utils/extensions/bloc_extension.dart';
import 'package:product_catalog/src/core/utils/talker_logger_util.dart';

class AppBloc extends Bloc<AppEvent, AppState> with StateNotifierMixin {
  AppBloc() : super(const AppStateSplash()) {
    on<AppEventCheckAuth>(_checkAuth);
    on<AppEventSendDeviceToken>((event, emit) => _sendDeviceToken());
    on<AppEventChangeState>(_changeState);
  }

  Future<void> _checkAuth(AppEventCheckAuth event, Emitter<AppState> emit) async {
    try {
      // Просто проверяем авторизацию без таймеров
      // Событие приходит от SplashScreen когда видео завершается

      emit(const AppStateInApp());
    } catch (e, st) {
      emit(AppStateError(message: '$e'));
      onError(e, st);
    }
  }

  void _changeState(AppEventChangeState event, Emitter<AppState> emit) => emit(event.state);

  @override
  void onError(Object error, StackTrace stackTrace) {
    TalkerLoggerUtil.talker.error('_tag #onError:', error, stackTrace);
    super.onError(error, stackTrace);
  }

  Future<void> _sendDeviceToken() async {
    try {
      // await _authRepository.sendDeviceToken();
    } on RestClientException catch (error, st) {
      // emit(AppState.error(message: error.message));
      onError(error, st);
    } catch (error, st) {
      // emit(AppState.error(message: 'Caught error: $error'));
      onError(error, st);
    }
  }
}

///
/// Events
///
/// Base event class for application-wide actions
abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

/// Event to check user authentication, carrying the app version string
final class AppEventCheckAuth extends AppEvent {
  final String version;

  const AppEventCheckAuth({required this.version});

  @override
  List<Object?> get props => [version];

  @override
  String toString() => 'AppEventCheckAuth(version: $version)';
}

/// Event to trigger exiting/logging out of the app
final class AppEventExiting extends AppEvent {
  const AppEventExiting();

  @override
  String toString() => 'AppEventExiting';
}

final class AppEventOnboardingSave extends AppEvent {
  const AppEventOnboardingSave();

  @override
  String toString() => 'AppEventOnboardingSave';
}

/// Event to send the device token (e.g., push token) to the backend
final class AppEventSendDeviceToken extends AppEvent {
  const AppEventSendDeviceToken();

  @override
  String toString() => 'AppEventSendDeviceToken';
}

/// Event to request a manual change of the app's state, carrying a new AppState
final class AppEventChangeState extends AppEvent {
  final AppState state;

  const AppEventChangeState({required this.state});

  @override
  List<Object?> get props => [state];

  @override
  String toString() => 'AppEventChangeState(state: $state)';
}

///
/// States
///
/// Base state class for the overall application flow
abstract class AppState extends Equatable {
  const AppState();

  @override
  List<Object?> get props => [];
}

/// State indicating the app is initializing/loading
final class AppStateLoading extends AppState {
  const AppStateLoading();
}

/// State indicating that the user is not authorized/authenticated
final class AppStateNotAuthorized extends AppState {
  const AppStateNotAuthorized();
}

/// State indicating that the user is inside the app (authenticated)
final class AppStateInApp extends AppState {
  const AppStateInApp();
}

/// State indicating that the onboarding flow should be shown
final class AppStateOnboarding extends AppState {
  const AppStateOnboarding();
}

/// State indicating that the splash screen should be shown
final class AppStateSplash extends AppState {
  const AppStateSplash();
}

/// State indicating that the current app version is not supported
final class AppStateNotAvailableVersion extends AppState {
  const AppStateNotAvailableVersion();
}

// /// State indicating that the PIN code screen should be displayed
// final class AppStatePincode extends AppState {
//   const AppStatePincode();
// }

/// State indicating that an error has occurred, holding an error message
final class AppStateError extends AppState {
  final String message;

  const AppStateError({required this.message});

  @override
  List<Object?> get props => [message];
}
