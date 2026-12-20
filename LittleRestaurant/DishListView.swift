import SwiftUI

/// A two-column menu of dishes grouped by the Assignment 2 data categories.
struct DishListView: View {
    @State private var dishes = Self.menuDishes
    @State private var hasAddedSpecial = false
    @State private var selectedCategory = "All"

    private let categories = ["All", "Breakfast", "Salads", "Main Courses", "Desserts", "Drinks"]

    /// Ten distinct dishes, with two in each of the five required categories.
    private static let menuDishes: [Dish] = [
        Dish(
            name: "Lemon Pepper Avocado Toast",
            category: "Breakfast",
            price: 12.50,
            description: "Smashed avocado on toasted sourdough with lemon zest, cracked pepper, and chili flakes.",
            imageName: "LemonAvocadoToast"
        ),
        Dish(
            name: "Lemon Ricotta Pancakes",
            category: "Breakfast",
            price: 13.00,
            description: "Fluffy ricotta pancakes brightened with lemon and served with seasonal berries.",
            imageName: "LemonRicottaPancakes"
        ),
        Dish(
            name: "Lemon Pepper Chicken Salad",
            category: "Salads",
            price: 16.50,
            description: "Grilled lemon pepper chicken over crisp greens with cucumber, tomato, and citrus vinaigrette.",
            imageName: "LemonPepperChickenSalad"
        ),
        Dish(
            name: "Lemon Pepper Chickpea Salad",
            category: "Salads",
            price: 14.00,
            description: "Chickpeas, greens, cucumber, and red onion tossed with lemon, olive oil, and black pepper.",
            imageName: "LemonChickpeaSalad"
        ),
        Dish(
            name: "Lemon Pepper Grilled Chicken",
            category: "Main Courses",
            price: 18.50,
            description: "Grilled chicken seasoned with lemon pepper, served with herbs and seasonal vegetables.",
            imageName: "LemonPepperChicken"
        ),
        Dish(
            name: "Lemon Pepper Salmon",
            category: "Main Courses",
            price: 22.00,
            description: "Roasted salmon with a bright lemon pepper crust and a side of seasonal greens.",
            imageName: "LemonPepperSalmon"
        ),
        Dish(
            name: "Classic Lemon Tart",
            category: "Desserts",
            price: 8.00,
            description: "Silky lemon curd in a crisp pastry shell, finished with a little whipped cream.",
            imageName: "ClassicLemonTart"
        ),
        Dish(
            name: "Lemon Pepper Shortbread",
            category: "Desserts",
            price: 6.50,
            description: "Buttery shortbread with lemon zest and a delicate hint of freshly cracked pepper.",
            imageName: "LemonPepperShortbread"
        ),
        Dish(
            name: "Fresh Lemonade",
            category: "Drinks",
            price: 5.00,
            description: "Freshly squeezed lemons, chilled water, and a touch of sweetness over ice.",
            imageName: "FreshLemonade"
        ),
        Dish(
            name: "Lemon Mint Sparkler",
            category: "Drinks",
            price: 5.50,
            description: "Lemon, fresh mint, and sparkling water served bright and cold.",
            imageName: "LemonMintSparkler"
        )
    ]

    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    private static let dailySpecial = Dish(
        name: "Lemon Pepper Shrimp Bowl",
        category: "Main Courses",
        price: 20.00,
        description: "Lemon pepper shrimp over herbed rice with greens and fresh lemon.",
        imageName: "LemonPepperShrimpBowl"
    )

    private var filteredDishes: [Dish] {
        guard selectedCategory != "All" else { return dishes }
        return dishes.filter { $0.category == selectedCategory }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Find the Best Food Around You")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(LittleLemonTheme.deepOlive)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)
                    .accessibilityAddTraits(.isHeader)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(categories, id: \.self) { category in
                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedCategory = category
                                }
                            } label: {
                                Text(category)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(selectedCategory == category ? LittleLemonTheme.ivory : LittleLemonTheme.deepOlive)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background {
                                        Capsule()
                                            .fill(selectedCategory == category ? LittleLemonTheme.olive : LittleLemonTheme.ivory)
                                    }
                                    .overlay {
                                        Capsule()
                                            .stroke(LittleLemonTheme.olive.opacity(selectedCategory == category ? 0 : 0.28), lineWidth: 1)
                                    }
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(selectedCategory == category ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 2)
                }
                .accessibilityLabel("Filter dishes by category")

                LazyVGrid(columns: columns, alignment: .center, spacing: 14) {
                    ForEach(filteredDishes, id: \.name) { dish in
                        NavigationLink {
                            DishDetailView(dish: dish)
                        } label: {
                            dishCard(dish)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
        }
        .background(LittleLemonTheme.parchment.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 6) {
                Button(action: addDailySpecial) {
                    Image(systemName: hasAddedSpecial ? "checkmark" : "plus")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(LittleLemonTheme.olive)
                        .frame(width: 54, height: 54)
                        .background(LittleLemonTheme.ivory, in: Circle())
                        .overlay(Circle().stroke(LittleLemonTheme.olive.opacity(0.25), lineWidth: 1))
                }
                .disabled(hasAddedSpecial)
                .accessibilityLabel(hasAddedSpecial ? "Daily special added" : "Add today's dish special")

                if hasAddedSpecial {
                    Text("Lemon Pepper Shrimp Bowl added")
                        .font(.caption)
                        .foregroundStyle(LittleLemonTheme.deepOlive)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .background(.ultraThinMaterial)
        }
        .navigationTitle("Dish List")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(LittleLemonTheme.parchment, for: .navigationBar)
    }

    private func dishCard(_ dish: Dish) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            dishImage(dish.imageName)
                .frame(maxWidth: .infinity)
                .frame(height: 104)
                .background(LittleLemonTheme.parchment)
                .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(dish.category.uppercased())
                .font(.caption2.weight(.semibold))
                .tracking(0.6)
                .foregroundStyle(LittleLemonTheme.olive)
                .lineLimit(1)

            Text(dish.name)
                .font(.headline)
                .foregroundStyle(LittleLemonTheme.deepOlive)
                .lineLimit(2)
                .frame(maxWidth: .infinity, minHeight: 42, alignment: .topLeading)

            Text(dish.description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(3)
                .frame(maxWidth: .infinity, minHeight: 45, alignment: .topLeading)

            Text(dish.price, format: .currency(code: "USD"))
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(LittleLemonTheme.deepOlive)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(LittleLemonTheme.ivory, in: RoundedRectangle(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(LittleLemonTheme.olive.opacity(0.24), lineWidth: 1)
        }
        .contentShape(RoundedRectangle(cornerRadius: 14))
    }

    @ViewBuilder
    private func dishImage(_ imageName: String) -> some View {
        if imageName.hasPrefix("sf:") {
            Image(systemName: String(imageName.dropFirst(3)))
                .font(.system(size: 42, weight: .regular))
                .foregroundStyle(LittleLemonTheme.olive)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .accessibilityHidden(true)
        } else {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 104)
                .clipped()
                .accessibilityHidden(true)
        }
    }

    private func addDailySpecial() {
        guard !hasAddedSpecial else { return }
        withAnimation(.easeInOut) {
            dishes.append(Self.dailySpecial)
            hasAddedSpecial = true
        }
    }
}

#Preview {
    NavigationStack {
        DishListView()
    }
}
