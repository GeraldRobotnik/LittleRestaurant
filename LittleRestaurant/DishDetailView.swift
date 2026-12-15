import SwiftUI

/// Data for one restaurant dish. Class 1 exercise: model a dish with a struct.
struct Dish {
    let name: String
    let category: String
    let price: Double
    let description: String
    let imageName: String
}

struct DishDetailView: View {
    let dish: Dish

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                dishArtwork

                VStack(alignment: .leading, spacing: 12) {
                    Text(dish.category.uppercased())
                        .font(.subheadline.weight(.semibold))
                        .tracking(1.2)
                        .foregroundStyle(LittleLemonTheme.deepOlive)

                    Text(dish.name)
                        .font(.largeTitle.bold())
                        .foregroundStyle(LittleLemonTheme.olive)

                    Text(dish.price, format: .currency(code: "USD"))
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.green)

                    Text(dish.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
        }
        .background(LittleLemonTheme.parchment.ignoresSafeArea())
        .navigationTitle(dish.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private var dishArtwork: some View {
        if dish.imageName.hasPrefix("sf:") {
            Image(systemName: String(dish.imageName.dropFirst(3)))
                .font(.system(size: 104, weight: .regular))
                .foregroundStyle(LittleLemonTheme.olive)
                .frame(maxWidth: .infinity)
                .frame(height: 250)
                .background(LittleLemonTheme.parchment)
                .accessibilityLabel("Illustration for \(dish.name)")
        } else {
            Image(dish.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 250)
                .frame(maxWidth: .infinity)
                .clipped()
                .accessibilityLabel("Photo of \(dish.name)")
        }
    }
}

#Preview {
    NavigationStack {
        DishDetailView(dish: Dish(
            name: "Lemon Chicken",
            category: "Main Course",
            price: 18.50,
            description: "Grilled chicken with fresh lemon, herbs, and seasonal vegetables.",
            imageName: "LittleLemonDinner"
        ))
    }
}
