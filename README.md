<img src="https://raw.githubusercontent.com/alomia/cardinal/main/assets/github-header.png" alt="Cardinal header" />

# Cardinal

Cardinal is a modern, declarative, and type-safe CLI framework for Dart. It focuses on providing a clean developer experience by treating commands as first-class citizens and minimizing boilerplate code.

Unlike traditional argument parsers that require manual setup for every flag and positional argument, Cardinal allows you to define your CLI structure declaratively. It handles the complexity of parsing, valiWdation, and help generation, letting you focus on the logic of your commands.

## Key Features

- **Declarative Command System**: Define commands and subcommands with a simple and expressive API.
- **Type-Safe Arguments**: Support for string, integer, and double positional arguments with automatic validation.
- **Flexible Options**: Define flags and valued options with support for abbreviations and aliases.
- **Rich Execution Context**: Access parsed data through a powerful and easy-to-use context object.
- **Zero Boilerplate**: Designed to keep your code clean and manageable even as your CLI grows.

## Installation

Add Cardinal to your `pubspec.yaml` file:

```yaml
dependencies:
  cardinal: ^0.3.0
```

Then run:

```bash
dart pub get
```

## Getting Started

Building a CLI with Cardinal involves three main steps: defining commands, setting up the application, and running it.

### 1. Define a Command

Each command in Cardinal is a class that extends `CardinalCommand`.

```dart
import 'package:cardinal/cardinal.dart';

class GreetCommand extends CardinalCommand {
  GreetCommand()
      : super(
          name: 'greet',
          description: 'Greets a person with an optional greeting.',
          arguments: [
            stringArgument(
              name: 'name',
              help: 'The name of the person to greet.',
              required: true,
            ),
          ],
          options: [
            stringOption(
              name: 'greeting',
              abbr: 'g',
              help: 'The greeting to use.',
              defaultValue: 'Hello',
            ),
          ],
        );

  @override
  Future<void> execute(CardinalContext context) async {
    final name = context.argument<String>('name')!;
    final greeting = context.option<String>('greeting')!;
    print('$greeting, $name!');
  }
}
```

### 2. Create the Application

The `CardinalApp` class serves as the entry point for your CLI.

```dart
import 'package:cardinal/cardinal.dart';
import 'commands/greet_command.dart';

void main(List<String> args) {
  final app = CardinalApp(
    name: 'mycli',
    description: 'A dedicated CLI application built with Cardinal.',
    commands: [
      GreetCommand(),
    ],
  );

  app.run(args);
}
```

### 3. Usage

```bash
dart run bin/main.dart greet John --greeting Welcome
# Output: Welcome, John!
```

## Advanced Concepts

### Subcommands

Cardinal supports nesting commands to create complex CLI structures similar to `git` or `docker`.

```dart
class MathCommand extends CardinalCommand {
  MathCommand()
      : super(
          name: 'math',
          description: 'Mathematical operations.',
          subcommands: [
            AddCommand(),
            SubtractCommand(),
          ],
        );

  @override
  Future<void> execute(CardinalContext context) async {
    // Logic for top-level command if no subcommand is provided.
  }
}
```

### Type Validation

Cardinal automatically ensures that arguments and options match their defined types. For example, an `intArgument` will return an error message to the user if they provide a non-integer value.

### Global Options

Options can be defined at the application level to be available across all commands.

```dart
final app = CardinalApp(
  name: 'mycli',
  description: '...',
  globalOptions: [
    flagOption(
      name: 'verbose',
      abbr: 'v',
      help: 'Enable verbose logging.',
    ),
  ],
);
```

## API Overview

### Commands
- `CardinalCommand`: Base class for all commands.
- `CardinalApp`: Main entry point class.

### Context
- `CardinalContext`: Provides `argument<T>(name)`, `option<T>(name)`, and `flag(name)` methods.

### Definitions
- `stringArgument`, `intArgument`, `doubleArgument`: Methods to define positional arguments.
- `flagOption`, `stringOption`, `intOption`, `doubleOption`: Methods to define named options.

## Project Philosophy

Cardinal is guided by these core principles:

1. **Clarity**: Command definitions should be readable and serve as documentation for the CLI structure.
2. **Predictability**: The behavior of the parser and validator should be intuitive for both developers and end-users.
3. **Efficiency**: Reduce the time spent on CLI infrastructure and focus on the actual functionality.
4. **Resilience**: Provide helpful error messages and robust parsing to ensure a smooth user experience.