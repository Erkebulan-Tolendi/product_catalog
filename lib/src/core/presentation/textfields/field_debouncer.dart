import 'dart:async';

import 'package:flutter/material.dart';

/// A utility class to debounce actions, useful for managing frequent events like text field changes.
///
/// The [FieldDebouncer] ensures that a given action is executed only after a specified duration
/// has passed since the last event, preventing excessive calls to the action.
class FieldDebouncer {
  /// The duration to wait before triggering the action.
  final int milliseconds;

  /// The timer used to track the debounce delay.
  Timer? _timer;

  /// Creates a [FieldDebouncer] with the specified debounce duration.
  FieldDebouncer({required this.milliseconds});

  /// Executes the given [action] after the debounce duration.
  ///
  /// If another call to [debounce] is made within the duration, the timer is reset.
  void debounce(VoidCallback action) {
    // Cancel the previous timer if it exists.
    _timer?.cancel();

    // Start a new timer to execute the action after the delay.
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  /// Cancels any pending debounced actions and disposes of the timer.
  void dispose() => _timer?.cancel();
}
