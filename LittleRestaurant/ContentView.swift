import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    Image("LittleLemonLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 172, maxHeight: 58)
                        .accessibilityLabel("Little Lemon")

                    dinnerHero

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
            GeometryReader { geometry in
                Image("LittleLemonDinner")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
            }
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

#Preview {
    ContentView()
}
    
#Playground {
    _ = 1+2
}
