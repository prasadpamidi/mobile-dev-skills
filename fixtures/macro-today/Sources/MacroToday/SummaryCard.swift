import SwiftUI

struct SummaryCard: View {
    let log: DayLog
    @State private var expanded = false
    @State private var pulse = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    Circle().stroke(.gray.opacity(0.2), lineWidth: 10)
                    Circle()
                        .trim(from: 0, to: min(Double(log.caloriesEaten) / Double(log.calorieGoal), 1))
                        .stroke(.orange, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .scaleEffect(pulse ? 1.04 : 1)
                }
                .frame(width: 72, height: 72)
                .onAppear {
                    withAnimation(.easeInOut(duration: 0.9).repeatForever()) { pulse = true }
                }

                VStack(alignment: .leading) {
                    Text("\(log.caloriesEaten) / \(log.calorieGoal) kcal").font(.title2.bold())
                    Text("\(log.calorieGoal - log.caloriesEaten) left").foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.down")
                    .rotationEffect(.degrees(expanded ? 180 : 0))
            }
            .contentShape(Rectangle())
            .onTapGesture { expanded.toggle() }

            if expanded {
                MacroRow(label: String(localized: "Protein"), value: log.protein, goal: log.proteinGoal)
                MacroRow(label: String(localized: "Carbs"), value: log.carbs, goal: log.carbGoal)
                MacroRow(label: String(localized: "Fat"), value: log.fat, goal: log.fatGoal)
            }
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2)
    }
}
