import Foundation

public struct AnalysisSettings: Codable, Equatable {
    public var depth: Int = 20
    public var multiPV: Int = 3
    public var moveTimeMilliseconds: Int = 2_000
    public var threads: Int = 2
    public var hashMegabytes: Int = 128

    public init() {}

    public func validated() -> AnalysisSettings {
        var copy = self
        copy.depth = min(max(depth, 1), 40)
        copy.multiPV = min(max(multiPV, 1), 5)
        copy.moveTimeMilliseconds = min(max(moveTimeMilliseconds, 100), 30_000)
        copy.threads = min(max(threads, 1), 16)
        copy.hashMegabytes = min(max(hashMegabytes, 16), 2048)
        return copy
    }
}
