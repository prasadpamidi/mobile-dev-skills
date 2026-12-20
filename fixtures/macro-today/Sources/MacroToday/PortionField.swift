import SwiftUI

struct PortionField: View {
    @Binding var portions: Double
    @State private var text = ""

    var body: some View {
        TextField("1", text: $text)
            .frame(width: 44)
            .multilineTextAlignment(.trailing)
            .onAppear { text = portions == portions.rounded() ? String(Int(portions)) : String(portions) }
            .onChange(of: text) { _, newValue in
                let cleaned = newValue.replacingOccurrences(of: ",", with: "")
                portions = Double(cleaned) ?? 0
            }
    }
}
