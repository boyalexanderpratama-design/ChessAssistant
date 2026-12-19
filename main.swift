import SwiftUI
import ChessAssistantCore

@main
struct ChessAssistantDemo: App {
    var body: some Scene {
        WindowGroup { DashboardView() }
    }
}

struct DashboardView: View {
    @State private var settings = AnalysisSettings()
    @State private var status = "Engine belum terhubung"

    var body: some View {
        NavigationStack {
            Form {
                Section("Analysis mode") {
                    Label("Live Analysis", systemImage: "waveform.path")
                    Label("Game Review (PGN)", systemImage: "doc.text.magnifyingglass")
                }
                Section("Stockfish 18 settings") {
                    Stepper("Depth: \(settings.depth)", value: $settings.depth, in: 1...40)
                    Stepper("MultiPV: \(settings.multiPV)", value: $settings.multiPV, in: 1...5)
                    Stepper("Move time: \(settings.moveTimeMilliseconds) ms",
                            value: $settings.moveTimeMilliseconds, in: 100...30_000, step: 100)
                    Stepper("Threads: \(settings.threads)", value: $settings.threads, in: 1...16)
                    Stepper("Hash: \(settings.hashMegabytes) MB",
                            value: $settings.hashMegabytes, in: 16...2048, step: 16)
                }
                Section("Engine status") {
                    Text(status)
                    Text("Maia CoreML: adapter belum dikonfigurasi")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Chess Assistant")
        }
    }
}
