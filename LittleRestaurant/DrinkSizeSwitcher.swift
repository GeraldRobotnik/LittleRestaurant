import SwiftUI

struct DrinkSizeSwitcher: View {
    // MARK: - Selection

    @State private var size = 1

    /*
     The buttons write to one state value. These two switches independently
     translate that value into the icon size and the label on the menu.
     */
    private var iconSize: CGFloat {
        switch size {
        case 1: return 100
        case 2: return 140
        case 3: return 170
        default: return 100
        }
    }

    private var sizeLabel: String {
        switch size {
        case 1: return "Small Drink"
        case 2: return "Medium Drink"
        case 3: return "Large Drink"
        default: return "Small Drink"
        }
    }

    // MARK: - Layout

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("House Lemonade")
                    .font(LittleLemonTheme.display(34, relativeTo: .largeTitle))
                    .accessibilityAddTraits(.isHeader)

                lemonadeCard

                Text("Choose a size")
                    .font(.headline)

                sizeControls
            }
            .foregroundStyle(LittleLemonTheme.olive)
            .multilineTextAlignment(.center)
            .padding(24)
            .frame(maxWidth: 420)
            .frame(maxWidth: .infinity)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background(LittleLemonTheme.parchment.ignoresSafeArea())
        .navigationTitle("Drinks")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Lemonade card

    private var lemonadeCard: some View {
        VStack(spacing: 12) {
            // Reserve room for the large size so changing the icon leaves the controls in place.
            Text("🍹")
                .font(.system(size: iconSize))
                .frame(height: 208)
                .accessibilityHidden(true)

            Rectangle()
                .fill(LittleLemonTheme.brass)
                .frame(width: 36, height: 2)
                .accessibilityHidden(true)

            Text(sizeLabel)
                .font(LittleLemonTheme.display(23, relativeTo: .title2))
                .accessibilityIdentifier("drinkSizeLabel")
        }
        .foregroundStyle(LittleLemonTheme.olive)
        .padding(.vertical, 24)
        .frame(maxWidth: .infinity)
        .background(LittleLemonTheme.ivory, in: RoundedRectangle(cornerRadius: 4))
        .overlay {
            RoundedRectangle(cornerRadius: 4)
                .strokeBorder(LittleLemonTheme.brass.opacity(0.45))
                .allowsHitTesting(false)
        }
    }

    // MARK: - Size buttons

    private var sizeControls: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 8) {
                sizeButton("Small", symbol: "S", value: 1)
                sizeButton("Medium", symbol: "M", value: 2)
                sizeButton("Large", symbol: "L", value: 3)
            }
            .fixedSize(horizontal: true, vertical: false)

            VStack(spacing: 8) {
                sizeButton("Small", symbol: "S", value: 1)
                sizeButton("Medium", symbol: "M", value: 2)
                sizeButton("Large", symbol: "L", value: 3)
            }
        }
        .buttonStyle(.borderedProminent)
    }

    private func sizeButton(_ title: String, symbol: String, value: Int) -> some View {
        let isSelected = size == value

        return Button {
            size = value
        } label: {
            VStack(spacing: 4) {
                // The visible checkmark and selected trait convey selection without relying on color.
                Text(isSelected ? "✓" : symbol)
                    .font(.caption.weight(.bold))
                    .accessibilityHidden(true)
                Text(title)
            }
            .frame(minHeight: 44)
        }
        .buttonBorderShape(.roundedRectangle(radius: 4))
        .tint(isSelected ? LittleLemonTheme.deepOlive : LittleLemonTheme.olive)
        .foregroundStyle(LittleLemonTheme.parchment)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    NavigationStack {
        DrinkSizeSwitcher()
    }
}
