import 'dart:io';

/// Utility class for identifying OS signals.
class Signals {
  /// Returns `true` if the signal is SIGINT (Ctrl+C).
  static bool isSigInt(ProcessSignal signal) => signal == ProcessSignal.sigint;

  /// Returns `true` if the signal is SIGTERM (Termination).
  static bool isSigTerm(ProcessSignal signal) => signal == ProcessSignal.sigterm;

  /// Returns `true` if the signal is SIGHUP (Hangup).
  static bool isSigHup(ProcessSignal signal) =>
      !Platform.isWindows && signal == ProcessSignal.sighup;

  /// Returns `true` if the signal is SIGKILL.
  ///
  /// Note: SIGKILL cannot be caught or handled by the process.
  static bool isKill(ProcessSignal signal) => signal == ProcessSignal.sigkill;

  /// Returns `true` if the signal is SIGUSR1.
  static bool isSigUsr1(ProcessSignal signal) =>
      !Platform.isWindows && signal == ProcessSignal.sigusr1;

  /// Returns `true` if the signal is SIGUSR2.
  static bool isSigUsr2(ProcessSignal signal) =>
      !Platform.isWindows && signal == ProcessSignal.sigusr2;
}

/// An abstract class for handling OS signals.
///
/// Extend this class and pass it to [CardinalApp] to handle process interruptions.
abstract class InterruptHandler {
  /// Called when a SIGINT signal (Ctrl+C) is received.
  void onSigInt() {}

  /// Called when a SIGTERM signal is received.
  void onSigTerm() {}

  /// Called when a SIGHUP signal is received.
  ///
  /// This signal is not supported on Windows.
  void onSigHup() {}

  /// Called when a SIGUSR1 signal is received.
  ///
  /// This signal is not supported on Windows.
  void onSigUsr1() {}

  /// Called when a SIGUSR2 signal is received.
  ///
  /// This signal is not supported on Windows.
  void onSigUsr2() {}

  /// Called when a SIGKILL signal is received.
  ///
  /// Note: SIGKILL cannot be caught or handled by the process in most environments.
  /// This is included for consistency with the [Signals] utility.
  void onKill() {}
}
