import SwiftUI

struct QuickAddBar: View {
    let log: DayLog
    @State private var confirmation: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                ForEach(DayLog.quickItems) { item in
                    Button("\(item.emoji) \(item.name)") { add(item) }
                        .buttonStyle(.bordered)
                }
            }
            if let confirmation {
                Text(confirmation)
                    .font(.footnote.bold())
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
    }

    private func add(_ item: QuickItem) {
        log.add(item)
        withAnimation { confirmation = "Added \(item.name)" }
        Task {
            try? await Task.sleep(for: .seconds(1.5))
            withAnimation { confirmation = nil }
        }
    }
}
