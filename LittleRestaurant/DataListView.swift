import SwiftUI

struct DataListView: View {
    private let drinks = ["Sparkling Water", "Mint Lemonade", "Espresso"]
    private let favoriteDishes = [
        "Greek Salad",
        "Bruschetta",
        "Grilled Halloumi",
        "Lemon Chicken",
        "Lemon Cake"
    ]

    var body: some View {
        List {
            Section("Drinks") {
                ForEach(drinks, id: \.self) { drink in
                    Text(drink)
                }
            }

            Section("Favorite Dishes") {
                ForEach(favoriteDishes, id: \.self) { dish in
                    Text(dish)
                }
            }
        }
        .navigationTitle("Little Lemon Menu")
    }
}

#Preview {
    NavigationStack {
        DataListView()
    }
}
