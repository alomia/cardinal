/// Represents a positional argument in a CLI command.
abstract class CardinalArgument<T> {
  /// The name of the argument, used in help messages and for retrieval from context.
  final String name;

  /// A help description for the argument.
  final String help;

  /// Whether this argument is required to be provided by the user.
  final bool required;

  /// The default value for the argument if it's not provided.
  final T? defaultValue;

  /// Creates a new [CardinalArgument] instance.
  const CardinalArgument({
    required this.name,
    required this.help,
    this.required = false,
    this.defaultValue,
  });

  /// Parses the raw string [value] into the expected type [T].
  T? parse(String? value);

  /// Validates the raw string [raw] value.
  ///
  /// Returns an error message if validation fails, otherwise returns `null`.
  String? validate(String? raw) {
    if (required && (raw == null || raw.isEmpty)) {
      return 'Missing required argument <$name>';
    }

    if (raw != null && parse(raw) == null) {
      return 'Invalid value for <$name>: "$raw"';
    }

    return null;
  }
}

class _StringArgument extends CardinalArgument<String> {
  const _StringArgument({
    required super.name,
    required super.help,
    super.required,
    super.defaultValue,
  });

  @override
  String? parse(String? value) => value ?? defaultValue;
}

class _IntArgument extends CardinalArgument<int> {
  const _IntArgument({
    required super.name,
    required super.help,
    super.required,
    super.defaultValue,
  });

  @override
  int? parse(String? value) {
    if (value == null) return defaultValue;
    return int.tryParse(value);
  }
}

class _DoubleArgument extends CardinalArgument<double> {
  const _DoubleArgument({
    required super.name,
    required super.help,
    super.required,
    super.defaultValue,
  });

  @override
  double? parse(String? value) {
    if (value == null) return defaultValue;
    return double.tryParse(value);
  }
}

/// Creates a string-typed positional argument.
CardinalArgument<String> stringArgument({
  required String name,
  required String help,
  bool required = false,
  String? defaultValue,
}) {
  return _StringArgument(
    name: name,
    help: help,
    required: required,
    defaultValue: defaultValue,
  );
}

/// Creates an integer-typed positional argument.
CardinalArgument<int> intArgument({
  required String name,
  required String help,
  bool required = false,
  int? defaultValue,
}) {
  return _IntArgument(
    name: name,
    help: help,
    required: required,
    defaultValue: defaultValue,
  );
}

/// Creates a double-typed positional argument.
CardinalArgument<double> doubleArgument({
  required String name,
  required String help,
  bool required = false,
  double? defaultValue,
}) {
  return _DoubleArgument(
    name: name,
    help: help,
    required: required,
    defaultValue: defaultValue,
  );
}
