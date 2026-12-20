import SwiftUI

struct WaterRow: View {
    @Binding var liters: Double

    var body: some View {
        HStack {
            Label("Water", systemImage: "drop.fill")
            Spacer()
            Text(String(format: "%.1f L", liters))
            Stepper("", value: $liters, in: 0...5, step: 0.25).labelsHidden()
        }
    }
}
