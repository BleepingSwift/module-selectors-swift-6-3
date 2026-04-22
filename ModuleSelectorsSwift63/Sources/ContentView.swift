import SwiftUI

struct ContentView: View {
    @State private var selectedExample = 0

    var body: some View {
        NavigationStack {
            List {
                Section("What Are Module Selectors?") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Swift 6.3 introduces the :: operator (SE-0491) to disambiguate names that come from different modules.")
                            .font(.subheadline)
                        Text("ModuleName::TypeName")
                            .font(.system(.body, design: .monospaced))
                            .padding(8)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(.vertical, 4)
                }

                Section("Shadowed Type Resolution") {
                    ExampleCardView(
                        title: "Local Type Shadows an Import",
                        scenario: "Your module defines a type with the same name as an imported one.",
                        codeBefore: """
                        import RocketEngine

                        struct RocketEngine { }

                        // Which RocketEngine.Fuel?
                        let fuel = Fuel()
                        """,
                        codeAfter: """
                        import RocketEngine

                        struct RocketEngine { }

                        let fuel = RocketEngine::Fuel()
                        """
                    )
                }

                Section("Ambiguous Extensions") {
                    ExampleCardView(
                        title: "Two Modules Extend the Same Type",
                        scenario: "Both AnalyticsA and AnalyticsB add .event() to String.",
                        codeBefore: """
                        import AnalyticsA
                        import AnalyticsB

                        // Compiler error: ambiguous
                        "checkout_started".event()
                        """,
                        codeAfter: """
                        AnalyticsA::String.event(
                            "checkout_started"
                        )
                        """
                    )
                }

                Section("Other Syntax Forms") {
                    SyntaxCardView(
                        title: "Nested Types",
                        code: "Spacecraft.IonThruster::Engine",
                        detail: "The :: binds to the last component, resolving Engine from the IonThruster module."
                    )

                    SyntaxCardView(
                        title: "Macros",
                        code: "#MyMacros::stringify(value)",
                        detail: "Disambiguate macro names the same way you would types or functions."
                    )

                    SyntaxCardView(
                        title: "Enum Dot Syntax",
                        code: ".ModuleName::caseName",
                        detail: "Works with leading-dot syntax for enum cases from a specific module."
                    )
                }

                Section("What You Can't Do") {
                    SyntaxCardView(
                        title: "Declare with Module Prefix",
                        code: "struct NASA::Scrubber { }",
                        detail: "Not allowed. Module selectors are for references only, not declarations."
                    )
                }

                Section("Live Demo") {
                    NavigationLink("Try Disambiguation in Action") {
                        DisambiguationDemoView()
                    }
                }
            }
            .navigationTitle("Module Selectors")
        }
    }
}

#Preview {
    ContentView()
}