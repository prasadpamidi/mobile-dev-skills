import SwiftUI

struct MacroRow: View {
    let label: String
    let value: Double
    let goal: Double

    private var tint: Color {
        switch label {
        case "Protein": return .red
        case "Carbs": return .orange
        case "Fat": return .blue
        default: return .gray
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                Spacer()
                Text("\(Int(value)) / \(Int(goal)) g").foregroundStyle(.secondary)
            }
            .font(.subheadline)
            ProgressView(value: min(value / goal, 1)).tint(tint)
        }
    }
}
