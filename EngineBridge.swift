import Foundation

/// Native integration boundary. Implement with a C/C++ bridge to Stockfish's UCI
/// search API or a bundled iOS-compatible engine executable controlled safely
/// through pipes. Do not shell out from the iOS process.
public protocol ChessEngine {
    func configure(_ settings: AnalysisSettings) async throws
    func analyse(fen: String) async throws -> [EngineLine]
    func stop() async
}

public enum EngineBridgeError: Error {
    case notConfigured
    case engineUnavailable
    case invalidPosition
}

/// Placeholder makes the app compile without pretending analysis is available.
public struct UnconfiguredEngine: ChessEngine {
    public init() {}
    public func configure(_ settings: AnalysisSettings) async throws {
        throw EngineBridgeError.engineUnavailable
    }
    public func analyse(fen: String) async throws -> [EngineLine] {
        throw EngineBridgeError.engineUnavailable
    }
    public func stop() async {}
}
