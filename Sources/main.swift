import Foundation

// MARK: - Argument Parsing

let args = Array(CommandLine.arguments.dropFirst())

func flagValue(_ flag: String) -> String? {
    guard let idx = args.firstIndex(of: flag), idx + 1 < args.count else { return nil }
    return args[idx + 1]
}

func hasFlag(_ flag: String) -> Bool {
    args.contains(flag)
}

func countValue() -> Int {
    if let val = flagValue("--count"), let n = Int(val), n > 0 {
        return n
    }
    return 1
}

func lengthValue(default defaultLen: Int) -> Int {
    if let val = flagValue("--length"), let n = Int(val), n > 0 {
        return n
    }
    return defaultLen
}

// MARK: - Generators

func generateV4(upper: Bool) -> String {
    let uuid = UUID().uuidString
    return upper ? uuid.uppercased() : uuid.lowercased()
}

func generateNanoID(length: Int) -> String {
    let alphabet = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-")
    var rng = SystemRandomNumberGenerator()
    var result = ""
    result.reserveCapacity(length)
    for _ in 0..<length {
        let index = Int.random(in: 0..<alphabet.count, using: &rng)
        result.append(alphabet[index])
    }
    return result
}

func generateHex(length: Int) -> String {
    let hexChars = Array("0123456789abcdef")
    var rng = SystemRandomNumberGenerator()
    var result = ""
    result.reserveCapacity(length)
    for _ in 0..<length {
        let index = Int.random(in: 0..<hexChars.count, using: &rng)
        result.append(hexChars[index])
    }
    return result
}

func generateTimestamp() -> String {
    let ms = Int64(Date().timeIntervalSince1970 * 1000)
    return String(ms)
}

// MARK: - Usage

func printUsage() {
    let usage = """
    fledge-plugin-uuid: Generate UUIDs and random identifiers

    USAGE:
        fledge uuid <command> [options]

    COMMANDS:
        v4          Generate a random UUID v4
                    --count N    Generate N UUIDs (default: 1)
                    --upper      Output in uppercase

        nano        Generate a nanoid-style short ID
                    --length N   ID length (default: 21)
                    --count N    Generate N IDs (default: 1)

        hex         Generate a random hex string
                    --length N   String length (default: 32)
                    --count N    Generate N strings (default: 1)

        timestamp   Generate a timestamp-based ID (ms since epoch)

        --help      Show this help message
    """
    print(usage)
}

// MARK: - Main

let command = args.first ?? "--help"

switch command {
case "v4":
    let count = countValue()
    let upper = hasFlag("--upper")
    for _ in 0..<count {
        print(generateV4(upper: upper))
    }

case "nano":
    let count = countValue()
    let length = lengthValue(default: 21)
    for _ in 0..<count {
        print(generateNanoID(length: length))
    }

case "hex":
    let count = countValue()
    let length = lengthValue(default: 32)
    for _ in 0..<count {
        print(generateHex(length: length))
    }

case "timestamp":
    print(generateTimestamp())

case "--help", "-h", "help":
    printUsage()

default:
    fputs("Error: unknown command '\(command)'\n", stderr)
    printUsage()
    exit(1)
}
