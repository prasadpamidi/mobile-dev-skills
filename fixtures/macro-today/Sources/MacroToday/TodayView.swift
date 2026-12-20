import SwiftUI

public struct TodayView: View {
    @State private var log = DayLog()

    public init() {}

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SummaryCard(log: log)
                    QuickAddBar(log: log)
                    Text("Meals").font(.title3.bold())
                    VStack(spacing: 0) {
                        ForEach($log.meals) { $meal in
                            MealRow(meal: $meal)
                            Divider()
                        }
                    }
                    WaterRow(liters: $log.waterLiters)
                }
                .padding()
            }
            .navigationTitle("Today")
        }
    }
}

#Preview { TodayView() }
