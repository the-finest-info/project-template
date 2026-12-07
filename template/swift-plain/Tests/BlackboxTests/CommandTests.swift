import Foundation
import Testing

/// Runs the built command as a separate process; `make blackbox` passes its path in
/// `BLACKBOX_COMMAND`.
private func command(_ arguments: String...) throws -> (status: Int32, output: String) {
  let path = try #require(
    ProcessInfo.processInfo.environment["BLACKBOX_COMMAND"],
    "run the blackbox tests with make blackbox")
  let process = Process()
  process.executableURL = URL(fileURLWithPath: path)
  process.arguments = arguments
  let pipe = Pipe()
  process.standardOutput = pipe
  try process.run()
  let data = pipe.fileHandleForReading.readDataToEndOfFile()
  process.waitUntilExit()
  return (process.terminationStatus, try #require(String(bytes: data, encoding: .utf8)))
}

@Test func greetsTheWorld() throws {
  let result = try command()
  #expect(result.status == 0)
  #expect(result.output == "Hello, world!\n")
}

@Test func greetsAName() throws {
  let result = try command("--name", "Alice")
  #expect(result.status == 0)
  #expect(result.output == "Hello, Alice!\n")
}
