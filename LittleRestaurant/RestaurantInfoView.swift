import SwiftUI

struct RestaurantInfoView: View {
    private let openingHours: [String: String] = [
        "Monday–Thursday": "11:00 AM–9:00 PM",
        "Friday–Saturday": "11:00 AM–10:00 PM",
        "Sunday": "10:00 AM–8:00 PM"
    ]

    private let dayOrder: [String: Int] = [
        "Monday–Thursday": 0,
        "Friday–Saturday": 1,
        "Sunday": 2
    ]

    // Dictionary iteration has no presentation order. Convert its entries into an array,
    // then sort that array so the hours always appear in weekday order.
    private var orderedHours: [RestaurantInfoRow] {
        Array(openingHours.map { RestaurantInfoRow(day: $0.key, hours: $0.value) })
            .sorted { (dayOrder[$0.day] ?? .max) < (dayOrder[$1.day] ?? .max) }
    }

    var body: some View {
        List {
            Section("About Little Lemon") {
                Text("Little Lemon is a family-owned Mediterranean restaurant serving seasonal dishes inspired by family recipes.")
                    .font(.body)
            }

            Section("Opening Hours") {
                ForEach(orderedHours) { row in
                    LabeledContent(row.day, value: row.hours)
                }
            }

            Section("Our Values") {
                Label("Fresh, seasonal ingredients", systemImage: "leaf")
                Label("Mediterranean family recipes", systemImage: "fork.knife")
            }
        }
        .scrollContentBackground(.hidden)
        .background(LittleLemonTheme.parchment.ignoresSafeArea())
        .navigationTitle("Restaurant Info")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct RestaurantInfoRow: Identifiable {
    let day: String
    let hours: String

    var id: String { day }
}

#Preview {
    NavigationStack {
        RestaurantInfoView()
    }
}
