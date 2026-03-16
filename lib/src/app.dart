import 'dart:io';

import 'package:args/command_runner.dart';

import 'adapter_args.dart';
import 'command.dart';
import 'option.dart';
import 'signal.dart';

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

  /// An optional handler for OS signals.
  final InterruptHandler? interruptHandler;

  /// Creates a new [CardinalApp] instance.
  CardinalApp({
    required this.name,
    required this.description,
    this.globalOptions = const [],
    this.commands = const [],
    this.interruptHandler,
  });

  /// Runs the application with the given [args].
  ///
  /// This method parses the arguments, validates them, and executes
  /// the corresponding command. It handles [UsageException] by printing
  /// help information to stderr.
  Future<void> run(List<String> args) async {
    final runner = CommandRunner(name, description);

    if (interruptHandler != null) {
      _setupSignals(interruptHandler!);
    }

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

  void _setupSignals(InterruptHandler handler) {
    _watch(ProcessSignal.sigint, handler.onSigInt);
    _watch(ProcessSignal.sigterm, handler.onSigTerm);

    if (!Platform.isWindows) {
      _watch(ProcessSignal.sighup, handler.onSigHup);
      _watch(ProcessSignal.sigusr1, handler.onSigUsr1);
      _watch(ProcessSignal.sigusr2, handler.onSigUsr2);
    }
  }

  void _watch(ProcessSignal signal, void Function() callback) {
    try {
      signal.watch().listen((_) => callback());
    } catch (_) {
      // Some signals might not be watchable in certain environments.
    }
  }
}
