import 'package:cardinal/cardinal.dart';

import '../lib/commands/hello_command.dart';
import '../lib/commands/math_command.dart';

void main(List<String> args) {
  final app = CardinalApp(
    name: 'cardinal_example',
    description: 'A sample CLI demonstrating Cardinal features.',
    commands: [HelloCommand(), MathCommand()],
  );

  app.run(args);
}
