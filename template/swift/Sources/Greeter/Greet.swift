import Foundation

/// The greeting for a name; a blank or missing name greets the world.
public func greet(_ name: String?) -> String {
  let trimmed = name?.trimmingCharacters(in: .whitespaces) ?? ""
  return "Hello, \(trimmed.isEmpty ? "world" : trimmed)!"
}
