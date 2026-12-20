import SwiftUI

struct MealRow: View {
    @Binding var meal: Meal

    var body: some View {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"

        return HStack(spacing: 10) {
            Image(systemName: meal.done ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 18))
                .foregroundStyle(meal.done ? .green : .secondary)
                .onTapGesture { meal.done.toggle() }

            VStack(alignment: .leading, spacing: 2) {
                Text(meal.name).font(.body)
                Text("\(formatter.string(from: meal.loggedAt)) · \(formatPortions(meal.portions)) serving(s)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            PortionField(portions: $meal.portions)
            Text("\(meal.calories)").font(.body.bold())
        }
        .padding(.vertical, 8)
    }

    private func formatPortions(_ value: Double) -> String {
        value == value.rounded() ? String(Int(value)) : String(value)
    }
}
