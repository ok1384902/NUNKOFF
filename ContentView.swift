import SwiftUI
import FamilyControls
import ManagedSettings

struct ContentView: View {
    @State private var selection = FamilyActivitySelection()
    @State private var showPicker = false
    @State private var duration = 60
    @State private var isBlocking = false
    @State private var message = "Choose the apps you want to block."

    private let store = ManagedSettingsStore()

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Text("NUNKOFF")
                    .font(.system(size: 38, weight: .bold))

                Text("TAKE BACK YOUR TIME.")
                    .font(.caption)
                    .tracking(3)

                Text(message)
                    .multilineTextAlignment(.center)

                Button("Choose Apps") {
                    showPicker = true
                }
                .buttonStyle(.borderedProminent)

                VStack {
                    Text("Blocking duration")
                        .font(.headline)

                    Stepper(
                        "\(duration) minutes",
                        value: $duration,
                        in: 1...1440,
                        step: 5
                    )
                }
                .padding()

                Button(isBlocking ? "Session Running" : "Start Blocking") {
                    startBlocking()
                }
                .buttonStyle(.borderedProminent)
                .disabled(isBlocking || selection.applicationTokens.isEmpty)

                Spacer()
            }
            .padding()
            .sheet(isPresented: $showPicker) {
                NavigationStack {
                    FamilyActivityPicker(selection: $selection)
                        .navigationTitle("Choose Apps")
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }

    private func startBlocking() {
        Task {
            do {
                try await AuthorizationCenter.shared
                    .requestAuthorization(for: .individual)

                store.shield.applications = selection.applicationTokens

                isBlocking = true
                message = "Your focus session has started."

                try await Task.sleep(
                    for: .seconds(duration * 60)
                )

                store.shield.applications = nil

                isBlocking = false
                message = "Your session has finished."
            } catch {
                message = "Permission required to block apps."
            }
        }
    }
}
