import SwiftUI

/// Main navigation hub for the Little Lemon app.
struct SplashView: View {
    @State private var dishes = DishListView.menuDishes

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VStack(spacing: 8) {
                        Text("Lemon Restaurant")
                            .font(.system(size: 38, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                            .accessibilityAddTraits(.isHeader)

                        Text("Your favorite food")
                            .font(.title3.weight(.semibold))

                        Image(systemName: "fork.knife.circle.fill")
                            .font(.system(size: 72, weight: .medium))
                            .padding(.top, 12)
                            .accessibilityHidden(true)
                    }
                    .foregroundStyle(LittleLemonTheme.olive)
                    .padding(.bottom, 8)

                    VStack(spacing: 14) {
                        menuLink("Visit Menu", symbol: "list.bullet.rectangle") {
                            DishListView(dishes: $dishes)
                        }

                        DisclosureGroup("More restaurant tools") {
                            menuLink("Drink Size", symbol: "cup.and.saucer.fill") {
                                DrinkSizeSwitcher()
                            }

                            menuLink("Data List View", symbol: "list.bullet") {
                                DataListView()
                            }

                            menuLink("Featured Dish", symbol: "fork.knife") {
                                DishDetailView(dish: Self.featuredDish)
                            }

                            menuLink("Restaurant Info", symbol: "fork.knife.circle.fill") {
                                RestaurantInfoView()
                            }

                            menuLink("Bill Calculator", symbol: "wallet.bifold.fill") {
                                BillCalculatorView()
                            }

                            menuLink("Reservations", symbol: "calendar") {
                                ReservationForm()
                            }
                        }
                        .tint(LittleLemonTheme.olive)
                    }
                }
                .padding(24)
                .frame(maxWidth: 460)
                .frame(maxWidth: .infinity)
            }
            .scrollBounceBehavior(.basedOnSize)
            .background(LittleLemonTheme.parchment.ignoresSafeArea())
        }
    }

    private func menuLink<Destination: View>(
        _ title: String,
        symbol: String,
        @ViewBuilder destination: () -> Destination
    ) -> some View {
        NavigationLink(destination: destination) {
            HStack(spacing: 14) {
                Image(systemName: symbol)
                    .font(.system(size: 24, weight: .semibold))
                    .frame(width: 32)

                Text(title)
                    .font(.headline)

                Spacer(minLength: 0)
            }
            .padding()
            .foregroundStyle(LittleLemonTheme.parchment)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(LittleLemonTheme.olive)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .contentShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private static let featuredDish = Dish(
        name: "Lemon Chicken",
        category: "Main Course",
        price: 18.50,
        description: "Grilled chicken with fresh lemon, herbs, and seasonal vegetables.",
        imageName: "LittleLemonDinner"
    )
}

#Preview {
    SplashView()
}
