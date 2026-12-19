import Foundation

public enum EngineKind: String, Codable {
    case stockfish18
    case maia
}

public struct EngineLine: Codable, Equatable {
    public let multipv: Int
    public let depth: Int
    public let centipawns: Int?
    public let mateIn: Int?
    public let principalVariation: [String]
}

public enum MoveClassification: String, Codable {
    case brilliant, great, best, excellent, good
    case inaccuracy, mistake, blunder, book, forced
}

public struct ReviewedMove: Codable, Equatable {
    public let ply: Int
    public let san: String
    public let classification: MoveClassification
    public let centipawnLoss: Int?
}
