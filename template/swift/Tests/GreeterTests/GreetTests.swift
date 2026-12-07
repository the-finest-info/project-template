import Greeter
import Testing

@Test(arguments: [
  ("Alice", "Hello, Alice!"),
  ("  Bob ", "Hello, Bob!"),
  ("", "Hello, world!"),
  ("   ", "Hello, world!"),
])
func greetsTheTrimmedNameOrTheWorld(name: String, expected: String) {
  #expect(greet(name) == expected)
}

@Test func greetsTheWorldWithoutAName() {
  #expect(greet(nil) == "Hello, world!")
}
