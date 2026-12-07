/// What a run of the command writes and returns.
public struct CommandResult: Equatable, Sendable {
  /// The exit status: 0, or 2 for a usage error.
  public let status: Int32
  /// The text for standard output.
  public let output: String
  /// The text for standard error.
  public let error: String
}

/// Runs the command `__PROJECT__ [--name NAME]` for its arguments, without the program name.
public func run(_ arguments: [String]) -> CommandResult {
  var name: String?
  var rest = arguments[...]
  while let argument = rest.popFirst() {
    guard argument == "--name", let value = rest.popFirst() else {
      return CommandResult(status: 2, output: "", error: "usage: __PROJECT__ [--name NAME]\n")
    }
    name = value
  }
  return CommandResult(status: 0, output: greet(name) + "\n", error: "")
}
