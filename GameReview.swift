import Foundation

public struct GameReviewPlan {
    public var settings: AnalysisSettings
    public init(settings: AnalysisSettings = .init()) {
        self.settings = settings.validated()
    }
}

/// PGN parsing and legal move replay should be supplied by a tested chess-rules
/// library. Each resulting position is then sent to ChessEngine.analyse(fen:).
public protocol PGNPositionProvider {
    func positions(from pgn: String) throws -> [(ply: Int, san: String, fen: String)]
}

public struct GameReviewer {
    private let engine: ChessEngine
    public init(engine: ChessEngine) { self.engine = engine }

    public func review(pgn: String, positions: PGNPositionProvider,
                       settings: AnalysisSettings) async throws -> [EngineLine] {
        try await engine.configure(settings.validated())
        let replayed = try positions.positions(from: pgn)
        var results: [EngineLine] = []
        for position in replayed {
            results += try await engine.analyse(fen: position.fen)
        }
        return results
    }
}
