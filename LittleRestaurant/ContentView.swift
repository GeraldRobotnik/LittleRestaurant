import SwiftUI
import Playgrounds

// MARK: - Home screen

struct ContentView: View {
    var body: some View {
        // NavigationStack keeps track of the current screen and handles back navigation.
        NavigationStack {
            // Scrolling gives larger text room when the layout needs extra height.
            ScrollView {
                VStack(spacing: 18) {
                    Image("LittleLemonLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 172, maxHeight: 58)
                        .accessibilityLabel("Little Lemon")

                    dinnerHero

                    NavigationLink {
                        DataListView()
                    } label: {
                        Label("View Menu", systemImage: "list.bullet")
                            .font(.subheadline.weight(.semibold))
                            .frame(minHeight: 44)
                    }

                    // The reservation is the primary action. The other links sit below it.
                    VStack(spacing: 6) {
                        NavigationLink {
                            ReservationForm()
                        } label: {
                            Text("Reserve a Table")
                                .font(LittleLemonTheme.display(19, relativeTo: .headline))
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .padding(.vertical, 7)
                                .foregroundStyle(LittleLemonTheme.parchment)
                                .background(LittleLemonTheme.olive, in: RoundedRectangle(cornerRadius: 4))
                        }
                        .buttonStyle(.plain)

                        // SwiftUI tries the horizontal links first and stacks them if they do not fit.
                        ViewThatFits(in: .horizontal) {
                            HStack(spacing: 16) {
                                billLink
                                Rectangle()
                                    .fill(LittleLemonTheme.brass)
                                    .frame(width: 1, height: 14)
                                aboutLink
                            }
                            .fixedSize(horizontal: true, vertical: false)

                            VStack(spacing: 0) {
                                billLink
                                aboutLink
                            }
                        }
                        .font(.subheadline.weight(.semibold))
                    }

                }
                .foregroundStyle(LittleLemonTheme.olive)
                .tint(LittleLemonTheme.olive)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .frame(maxWidth: 420)
                .frame(maxWidth: .infinity)
            }
            .scrollBounceBehavior(.basedOnSize)
            .background(LittleLemonTheme.parchment.ignoresSafeArea())
        }
    }

    // MARK: - Dinner photo and headline

    private var dinnerHero: some View {
        VStack(alignment: .leading, spacing: 12) {
            Spacer(minLength: 130)

            Rectangle()
                .fill(LittleLemonTheme.brass)
                .frame(width: 35, height: 2)
                .accessibilityHidden(true)

            Text("Seasonal Mediterranean cooking")
                .font(LittleLemonTheme.display(34, relativeTo: .largeTitle))
                .accessibilityAddTraits(.isHeader)
        }
        .padding(24)
        .frame(maxWidth: .infinity, minHeight: 300, alignment: .bottomLeading)
        .foregroundStyle(LittleLemonTheme.parchment)
        .background {
            // Use the hero's measured size to crop the photo without stretching it.
            GeometryReader { geometry in
                Image("LittleLemonDinner")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
            }
            // The dark end of the gradient keeps the headline readable over the photo.
            .overlay {
                LinearGradient(
                    stops: [
                        .init(color: LittleLemonTheme.olive.opacity(0.05), location: 0),
                        .init(color: LittleLemonTheme.olive.opacity(0.65), location: 0.55),
                        .init(color: LittleLemonTheme.olive, location: 1)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            .accessibilityHidden(true)
        }
        .clipShape(RoundedRectangle(cornerRadius: 4))
    }

    // MARK: - Secondary navigation

    // Opening the calculator from home uses its default guest counts.
    private var billLink: some View {
        NavigationLink {
            BillCalculatorView()
        } label: {
            Text("Bill Calculator")
                .padding(.horizontal, 8)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
        }
    }

    private var aboutLink: some View {
        NavigationLink {
            AboutView()
        } label: {
            Text("About Little Lemon")
                .padding(.horizontal, 8)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
        }
    }
}

// MARK: - Xcode preview and Swift practice

// A preview renders this view independently in Xcode's canvas.
#Preview {
    ContentView()
}
    
// This playground expression runs separately from the home screen.
#Playground {
    _ = 1+2
}
