import SwiftUI

/// A menu of dishes grouped by the five categories in Assignment 2.
struct DishListView: View {
    private let categories = ["Breakfast", "Salads", "Main Courses", "Desserts", "Drinks"]

    /// The assignment's array of structures: ten distinct dishes, two per category.
    private static let dishes: [Dish] = [
        Dish(
            name: "Lemon Pepper Avocado Toast",
            category: "Breakfast",
            price: 12.50,
            description: "Smashed avocado on toasted sourdough with lemon zest, cracked pepper, and chili flakes.",
            imageName: "sf:sun.max.fill"
        ),
        Dish(
            name: "Lemon Ricotta Pancakes",
            category: "Breakfast",
            price: 13.00,
            description: "Fluffy ricotta pancakes brightened with lemon and served with seasonal berries.",
            imageName: "sf:sun.max.fill"
        ),
        Dish(
            name: "Lemon Pepper Chicken Salad",
            category: "Salads",
            price: 16.50,
            description: "Grilled lemon pepper chicken over crisp greens with cucumber, tomato, and citrus vinaigrette.",
            imageName: "sf:leaf.fill"
        ),
        Dish(
            name: "Lemon Pepper Chickpea Salad",
            category: "Salads",
            price: 14.00,
            description: "Chickpeas, greens, cucumber, and red onion tossed with lemon, olive oil, and black pepper.",
            imageName: "sf:leaf.fill"
        ),
        Dish(
            name: "Lemon Pepper Grilled Chicken",
            category: "Main Courses",
            price: 18.50,
            description: "Grilled chicken seasoned with lemon pepper, served with herbs and seasonal vegetables.",
            imageName: "sf:fork.knife"
        ),
        Dish(
            name: "Lemon Pepper Salmon",
            category: "Main Courses",
            price: 22.00,
            description: "Roasted salmon with a bright lemon pepper crust and a side of seasonal greens.",
            imageName: "sf:fish.fill"
        ),
        Dish(
            name: "Classic Lemon Tart",
            category: "Desserts",
            price: 8.00,
            description: "Silky lemon curd in a crisp pastry shell, finished with a little whipped cream.",
            imageName: "sf:birthday.cake.fill"
        ),
        Dish(
            name: "Lemon Pepper Shortbread",
            category: "Desserts",
            price: 6.50,
            description: "Buttery shortbread with lemon zest and a delicate hint of freshly cracked pepper.",
            imageName: "sf:birthday.cake.fill"
        ),
        Dish(
            name: "Fresh Lemonade",
            category: "Drinks",
            price: 5.00,
            description: "Freshly squeezed lemons, chilled water, and a touch of sweetness over ice.",
            imageName: "sf:cup.and.saucer.fill"
        ),
        Dish(
            name: "Lemon Mint Sparkler",
            category: "Drinks",
            price: 5.50,
            description: "Lemon, fresh mint, and sparkling water served bright and cold.",
            imageName: "sf:cup.and.saucer.fill"
        )
    ]

    var body: some View {
        List {
            ForEach(categories, id: \.self) { category in
                Section(category) {
                    ForEach(Self.dishes.filter { $0.category == category }, id: \.name) { dish in
                        NavigationLink {
                            DishDetailView(dish: dish)
                        } label: {
                            dishRow(dish)
                        }
                        .listRowBackground(LittleLemonTheme.ivory)
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(LittleLemonTheme.parchment)
        .navigationTitle("Dish List")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func dishRow(_ dish: Dish) -> some View {
        HStack(spacing: 12) {
            Image(systemName: symbol(for: dish.category))
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(LittleLemonTheme.olive)
                .frame(width: 42, height: 42)
                .background(LittleLemonTheme.parchment, in: RoundedRectangle(cornerRadius: 10))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                Text(dish.name)
                    .font(.headline)
                    .foregroundStyle(LittleLemonTheme.deepOlive)

                Text(dish.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer(minLength: 8)

            Text(dish.price, format: .currency(code: "USD"))
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(LittleLemonTheme.olive)
        }
        .padding(.vertical, 5)
    }

    private func symbol(for category: String) -> String {
        switch category {
        case "Breakfast": "sun.max.fill"
        case "Salads": "leaf.fill"
        case "Main Courses": "fork.knife"
        case "Desserts": "birthday.cake.fill"
        case "Drinks": "cup.and.saucer.fill"
        default: "fork.knife"
        }
    }
}

#Preview {
    NavigationStack {
        DishListView()
    }
}
