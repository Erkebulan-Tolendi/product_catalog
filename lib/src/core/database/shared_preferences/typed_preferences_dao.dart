import 'package:meta/meta.dart';
import 'package:product_catalog/src/core/database/shared_preferences/shared_preferences_dao.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preferences_entries.dart';

/// An abstract class representing a preference entry with a specific type [T].
///
/// Provides methods to get the current value, check if it exists,
/// set a new value, and remove the entry.
abstract class PreferencesEntry<T> {
  /// The current value of the preference entry, or `null` if it doesn't exist.
  T? get value;

  /// Indicates whether the preference entry exists.
  bool get exists;

  /// Sets the value of the preference entry.
  ///
  /// Persists the new [value] asynchronously.
  Future<void> setValue(T value);

  /// Removes the preference entry from storage.
  Future<void> remove();
}

/// An interface defining actions that can be performed on typed preferences.
abstract class ITypedPreferencesActions {
  // Future<Set<String>> keys();

  /// Clears all preference entries.
  Future<void> clear();
}

/// An interface for accessing typed preference entries.
abstract class ITypedPreferencesEntries {
  /// Retrieves a [PreferencesEntry] for a boolean value associated with [key].
  PreferencesEntry<bool> boolEntry(String key);

  /// Retrieves a [PreferencesEntry] for an integer value associated with [key].
  PreferencesEntry<int> intEntry(String key);

  /// Retrieves a [PreferencesEntry] for a double value associated with [key].
  PreferencesEntry<double> doubleEntry(String key);

  /// Retrieves a [PreferencesEntry] for a string value associated with [key].
  PreferencesEntry<String> stringEntry(String key);

  /// Retrieves a [PreferencesEntry] for a list of strings associated with [key].
  PreferencesEntry<List<String>> stringListEntry(String key);
}

/// An interface that combines actions and entries for typed preferences.
///
/// Implements both [ITypedPreferencesActions] and [ITypedPreferencesEntries].
abstract class ITypedPreferencesDao implements ITypedPreferencesActions, ITypedPreferencesEntries {}

class _TypedSharedPreferencesDaoDelegate extends SharedPreferencesDao {
  _TypedSharedPreferencesDaoDelegate(super.sharedPreferences, String name)
    : super(name: 'typed_$name');
}

/// An abstract class providing typed access to shared preferences.
///
/// Implements [ITypedPreferencesDao] and provides methods to access preference
/// entries of specific types.
abstract class TypedPreferencesDao implements ITypedPreferencesDao {
  @optionalTypeArgs
  late final Map<String, PreferencesEntry<dynamic>> _entries = {};
  final ISharedPreferencesDao _delegate;

  /// Creates an instance with the given [sharedPreferences] and [name].
  ///
  /// The [name] is used as a namespace for preference keys to avoid conflicts.
  TypedPreferencesDao(SharedPreferencesWithCache sharedPreferences, {required String name})
    : _delegate = _TypedSharedPreferencesDaoDelegate(sharedPreferences, name);

  // @override
  // Future<Set<String>> keys() => _delegate.getKeys();

  @override
  Future<void> clear() => _delegate.clear();

  @override
  PreferencesEntry<bool> boolEntry(String key) =>
      _entries.putIfAbsent(key, () => _BoolEntry(key, _delegate)) as PreferencesEntry<bool>;

  @override
  PreferencesEntry<int> intEntry(String key) =>
      _entries.putIfAbsent(key, () => _IntEntry(key, _delegate)) as PreferencesEntry<int>;

  @override
  PreferencesEntry<double> doubleEntry(String key) =>
      _entries.putIfAbsent(key, () => _DoubleEntry(key, _delegate)) as PreferencesEntry<double>;

  @override
  PreferencesEntry<String> stringEntry(String key) =>
      _entries.putIfAbsent(key, () => _StringEntry(key, _delegate)) as PreferencesEntry<String>;

  @override
  PreferencesEntry<List<String>> stringListEntry(String key) =>
      _entries.putIfAbsent(key, () => _StringListEntry(key, _delegate))
          as PreferencesEntry<List<String>>;
}
