import 'package:cardinal/cardinal.dart';

class MathCommand extends CardinalCommand {
  MathCommand()
    : super(
        name: 'math',
        description: 'Perform mathematical operations.',
        subcommands: [AddCommand(), MultiplyCommand()],
      );

  @override
  Future<void> execute(CardinalContext context) async {
    // This will only be called if 'math' is called without any subcommand.
    // Usually, you'd show help or just do nothing.
    print('Please specify a subcommand: add or multiply');
  }
}

class AddCommand extends CardinalCommand {
  AddCommand()
    : super(
        name: 'add',
        description: 'Add two numbers.',
        arguments: [
          doubleArgument(name: 'a', help: 'The first number.', required: true),
          doubleArgument(name: 'b', help: 'The second number.', required: true),
        ],
      );

  @override
  Future<void> execute(CardinalContext context) async {
    final a = context.argument<double>('a')!;
    final b = context.argument<double>('b')!;
    print('$a + $b = ${a + b}');
  }
}

class MultiplyCommand extends CardinalCommand {
  MultiplyCommand()
    : super(
        name: 'multiply',
        description: 'Multiply two numbers.',
        arguments: [
          doubleArgument(name: 'a', help: 'The first number.', required: true),
          doubleArgument(name: 'b', help: 'The second number.', required: true),
        ],
        options: [
          intOption(
            name: 'precision',
            abbr: 'p',
            help: 'Number of decimal places.',
            defaultValue: 2,
          ),
        ],
      );

  @override
  Future<void> execute(CardinalContext context) async {
    final a = context.argument<double>('a')!;
    final b = context.argument<double>('b')!;
    final precision = context.option<int>('precision')!;

    final result = a * b;
    print('$a * $b = ${result.toStringAsFixed(precision)}');
  }
}
