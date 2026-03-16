import 'dart:io';

import 'package:args/command_runner.dart';

import 'adapter_args.dart';
import 'command.dart';
import 'option.dart';

/// The main entry point for a Cardinal CLI application.
///
/// Use this class to define the application's name, description,
/// and register commands and global options.
class CardinalApp {
  /// The name of the application.
  final String name;

  /// A brief description of what the application does.
  final String description;

  /// Global options available across all commands.
  final List<CardinalOption> globalOptions;

  /// The list of top-level commands registered in the application.
  final List<CardinalCommand> commands;

  /// Creates a new [CardinalApp] instance.
  CardinalApp({
    required this.name,
    required this.description,
    this.globalOptions = const [],
    this.commands = const [],
  });

  /// Runs the application with the given [args].
  ///
  /// This method parses the arguments, validates them, and executes
  /// the corresponding command. It handles [UsageException] by printing
  /// help information to stderr.
  Future<void> run(List<String> args) async {
    final runner = CommandRunner(name, description);

    for (final opt in globalOptions) {
      opt.register(runner.argParser);
    }

    for (final cmd in commands) {
      runner.addCommand(ArgsCommandAdapter(cmd));
    }

    try {
      await runner.run(args);
    } on UsageException catch (e) {
      stderr.writeln(e.message);
      stderr.writeln('');
      stderr.writeln(e.usage);
      exitCode = 64;
    } catch (e) {
      print(e);
    }
  }
}
