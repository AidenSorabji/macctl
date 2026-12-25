// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct Macctl {
    static func main() {
        let version: String = "0.1.0"

        let arguments: [String] = CommandLine.arguments

        let numberOfElements: Int = arguments.count

        if numberOfElements < 2 {
            print("No arguments provided.")
            return
        }

        let command: String = arguments[1]

        switch command {
        case "sleep":
            print("sleep")

        case "restart":
            print("restart")

        case "shutdown":
            print("shutdown")

        case "help", "--help", "-h":
            print("""
macctl - macOS command-line utilities

USAGE:
    macctl <command>

COMMANDS:
    sleep       Put the Mac to sleep
    restart     Restart the Mac
    shutdown    Shut down the Mac
    help        Display this help message

OPTIONS:
    -h, --help      Show help
    -v, --version   Show version
""")

        case "version", "--version", "-v":
            print("""
macctl version \(version)
macOS utility toolkit
""")

        default:
            print("Unknown command: \(command)")
        }
    }
}
