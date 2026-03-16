import 'package:args/args.dart';

/// Represents a named option or flag in a CLI command.
abstract class CardinalOption {
  /// The name of the option.
  final String name;

  /// A help description for the option.
  final String help;

  /// An optional single-character abbreviation for the option.
  final String? abbr;

  /// Creates a new [CardinalOption] instance.
  CardinalOption({required this.name, required this.help, this.abbr});

  /// Registers this option with the provided [ArgParser].
  void register(ArgParser parser);
}

class _FlagOption extends CardinalOption {
  final bool defaultValue;
  final bool hidden;
  final List<String> aliases;

  _FlagOption({
    required super.name,
    required super.help,
    super.abbr,
    this.defaultValue = false,
    this.hidden = false,
    this.aliases = const [],
  });

  @override
  void register(ArgParser parser) {
    parser.addFlag(
      name,
      abbr: abbr,
      help: help,
      defaultsTo: defaultValue,
      hide: hidden,
      aliases: aliases,
    );
  }
}

class _ValueOption<T> extends CardinalOption {
  final T? defaultValue;
  final String? valueHelp;
  final Iterable<String>? allowed;
  final bool hidden;
  final List<String> aliases;

  _ValueOption({
    required super.name,
    required super.help,
    super.abbr,
    this.defaultValue,
    this.valueHelp,
    this.allowed,
    this.hidden = false,
    this.aliases = const [],
  });

  @override
  void register(ArgParser parser) {
    parser.addOption(
      name,
      abbr: abbr,
      help: help,
      valueHelp: valueHelp,
      allowed: allowed,
      defaultsTo: defaultValue?.toString(),
      hide: hidden,
      aliases: aliases,
    );
  }
}

/// Creates a boolean flag option.
CardinalOption flagOption({
  required String name,
  required String help,
  String? abbr,
  bool defaultValue = false,
  bool hidden = false,
  List<String> aliases = const [],
}) {
  return _FlagOption(
    name: name,
    help: help,
    abbr: abbr,
    defaultValue: defaultValue,
    hidden: hidden,
    aliases: aliases,
  );
}

/// Creates a string-valued option.
CardinalOption stringOption({
  required String name,
  required String help,
  String? abbr,
  String? defaultValue,
  String? valueHelp,
  Iterable<String>? allowed,
  bool hidden = false,
  List<String> aliases = const [],
}) {
  return _ValueOption<String>(
    name: name,
    help: help,
    abbr: abbr,
    defaultValue: defaultValue,
    valueHelp: valueHelp,
    allowed: allowed,
    hidden: hidden,
    aliases: aliases,
  );
}

/// Creates an integer-valued option.
CardinalOption intOption({
  required String name,
  required String help,
  String? abbr,
  int? defaultValue,
  String? valueHelp,
  Iterable<int>? allowed,
  bool hidden = false,
  List<String> aliases = const [],
}) {
  return _ValueOption<int>(
    name: name,
    help: help,
    abbr: abbr,
    defaultValue: defaultValue,
    valueHelp: valueHelp,
    allowed: allowed?.map((e) => e.toString()),
    hidden: hidden,
    aliases: aliases,
  );
}

/// Creates a double-valued option.
CardinalOption doubleOption({
  required String name,
  required String help,
  String? abbr,
  double? defaultValue,
  String? valueHelp,
  Iterable<double>? allowed,
  bool hidden = false,
  List<String> aliases = const [],
}) {
  return _ValueOption<double>(
    name: name,
    help: help,
    abbr: abbr,
    defaultValue: defaultValue,
    valueHelp: valueHelp,
    allowed: allowed?.map((e) => e.toString()),
    hidden: hidden,
    aliases: aliases,
  );
}
