import Foundation
import Observation

struct Meal: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var caloriesPerServing: Int
    var carbsPerServing: Double
    var portions: Double
    var loggedAt: Date
    var done: Bool = false

    var calories: Int { Int((Double(caloriesPerServing) * portions).rounded()) }
}

struct QuickItem: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let calories: Int
    let carbs: Double
}

@Observable
final class DayLog {
    var meals: [Meal]
    var calorieGoal = 2000
    var protein = 82.0
    var proteinGoal = 140.0
    var fat = 41.0
    var fatGoal = 70.0
    var carbGoal = 250.0
    var waterLiters = 1.2

    init(meals: [Meal] = DayLog.sample) { self.meals = meals }

    var caloriesEaten: Int { meals.reduce(0) { $0 + $1.calories } }
    var carbs: Double { meals.reduce(0) { $0 + $1.carbsPerServing * $1.portions } }

    func add(_ item: QuickItem) {
        meals.append(Meal(name: item.name, caloriesPerServing: item.calories,
                          carbsPerServing: item.carbs, portions: 1, loggedAt: .now))
    }

    static let quickItems = [
        QuickItem(emoji: "🍎", name: "Apple", calories: 95, carbs: 25),
        QuickItem(emoji: "☕️", name: "Coffee", calories: 5, carbs: 0),
        QuickItem(emoji: "🍌", name: "Banana", calories: 105, carbs: 27),
    ]

    static let sample: [Meal] = {
        let cal = Calendar.current, day = cal.startOfDay(for: .now)
        return [
            Meal(name: "Oatmeal & berries", caloriesPerServing: 320, carbsPerServing: 54, portions: 1,
                 loggedAt: cal.date(byAdding: .minute, value: 490, to: day)!),
            Meal(name: "Chicken salad", caloriesPerServing: 450, carbsPerServing: 22, portions: 1,
                 loggedAt: cal.date(byAdding: .minute, value: 765, to: day)!),
            Meal(name: "Greek yogurt", caloriesPerServing: 235, carbsPerServing: 32, portions: 2,
                 loggedAt: cal.date(byAdding: .minute, value: 960, to: day)!),
        ]
    }()
}
