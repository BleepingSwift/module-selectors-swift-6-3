import SwiftUI

struct DisambiguationDemoView: View {
    @State private var selectedModule: ModuleChoice = .moduleA
    @State private var results: [LogEntry] = []

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Imagine two analytics modules that both add a track() method. The :: operator tells the compiler which one to call.")
                        .font(.subheadline)
                }
            }

            Section("Pick a Module") {
                Picker("Module", selection: $selectedModule) {
                    ForEach(ModuleChoice.allCases) { choice in
                        Text(choice.displayName).tag(choice)
                    }
                }
                .pickerStyle(.segmented)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Resolved call:")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(selectedModule.resolvedCode)
                        .font(.system(.body, design: .monospaced))
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }

                Button("Track Event") {
                    let entry = LogEntry(
                        module: selectedModule.displayName,
                        event: "checkout_started",
                        timestamp: Date()
                    )
                    withAnimation {
                        results.insert(entry, at: 0)
                    }
                }
            }

            if !results.isEmpty {
                Section("Event Log") {
                    ForEach(results) { entry in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(entry.event)
                                    .font(.system(.subheadline, design: .monospaced))
                                Text("via \(entry.module)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(entry.timestamp, style: .time)
                                .font(.caption2)
                                .foregroundStyle(.tertiary)
                        }
                    }
                }
            }
        }
        .navigationTitle("Disambiguation Demo")
    }
}

enum ModuleChoice: String, CaseIterable, Identifiable {
    case moduleA
    case moduleB

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .moduleA: return "AnalyticsA"
        case .moduleB: return "AnalyticsB"
        }
    }

    var resolvedCode: String {
        switch self {
        case .moduleA: return "AnalyticsA::String.event(\"checkout_started\")"
        case .moduleB: return "AnalyticsB::String.event(\"checkout_started\")"
        }
    }
}

struct LogEntry: Identifiable {
    let id = UUID()
    let module: String
    let event: String
    let timestamp: Date
}