import 'argument.dart';
import 'context.dart';
import 'option.dart';

/// An abstract base class for defining CLI commands.
///
/// Subclass this to implement a specific command. Each command defines
/// its own [name], [description], [arguments], [options], and [subcommands].
abstract class CardinalCommand {
  /// The name of the command.
  final String name;

  /// A brief description of what the command does.
  final String description;

  /// Positional arguments accepted by the command.
  final List<CardinalArgument> arguments;

  /// Options (flags or values) accepted by the command.
  final List<CardinalOption> options;

  /// Subcommands of this command.
  final List<CardinalCommand> subcommands;

  /// Creates a new [CardinalCommand] instance.
  CardinalCommand({
    required this.name,
    required this.description,
    this.arguments = const [],
    this.options = const [],
    this.subcommands = const [],
  });

  /// Executes the command logic.
  ///
  /// The [context] provides access to parsed arguments and options.
  Future<void> execute(CardinalContext context);
}
