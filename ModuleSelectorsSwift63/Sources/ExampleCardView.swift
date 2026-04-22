import SwiftUI

struct ExampleCardView: View {
    let title: String
    let scenario: String
    let codeBefore: String
    let codeAfter: String

    @State private var showingResolution = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)

            Text(scenario)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            CodeBlockView(
                label: showingResolution ? "With ::" : "Before ::",
                code: showingResolution ? codeAfter : codeBefore,
                tint: showingResolution ? .green : .red
            )

            Button(showingResolution ? "Show Problem" : "Show Fix") {
                withAnimation(.easeInOut(duration: 0.25)) {
                    showingResolution.toggle()
                }
            }
            .font(.subheadline)
        }
        .padding(.vertical, 4)
    }
}