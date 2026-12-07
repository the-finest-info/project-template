import Testing

@testable import Greeter

@Test func greetsTheGivenName() {
  #expect(
    run(["--name", "Alice"]) == CommandResult(status: 0, output: "Hello, Alice!\n", error: ""))
}

@Test func greetsTheWorldWithoutArguments() {
  #expect(run([]).output == "Hello, world!\n")
}

@Test(arguments: [["--unknown"], ["--name"]])
func rejectsWrongArgumentsWithTheUsage(arguments: [String]) {
  let result = run(arguments)
  #expect(result.status == 2)
  #expect(result.output.isEmpty)
  #expect(result.error.hasPrefix("usage:"))
}
