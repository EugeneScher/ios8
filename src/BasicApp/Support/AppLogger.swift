import Foundation

enum AppLogger {
    static func info(_ message: String, category: String = "BasicApp") {
        print("ℹ️ [\(category)] \(message)")
    }

    static func error(_ message: String, category: String = "BasicApp") {
        print("❌ [\(category)] \(message)")
    }
}
