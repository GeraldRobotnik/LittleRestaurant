//
//  AboutView.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/23/26.
//

import SwiftUI

// MARK: - Restaurant information

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // This name refers to an image in Assets.xcassets.
                Image("LittleLemonLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 260)
                    .accessibilityLabel("Little Lemon")

                // VStack puts the heading and description on separate lines.
                VStack(spacing: 14) {
                    Text("About Little Lemon")
                        .font(LittleLemonTheme.heading)
                        .accessibilityAddTraits(.isHeader)

                    Text("Little Lemon serves seasonal Mediterranean dishes inspired by family recipes.")
                        .font(.body)
                }
                .multilineTextAlignment(.center)

                // HStack places the SF Symbols side by side. VoiceOver skips these decorative icons.
                HStack(spacing: 24) {
                    Image(systemName: "fork.knife")
                    Image(systemName: "leaf")
                    Image(systemName: "map")
                }
                .font(.title2)
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
                .foregroundStyle(LittleLemonTheme.parchment)
                .background(LittleLemonTheme.olive, in: RoundedRectangle(cornerRadius: 12))
                .accessibilityHidden(true)
            }
            .foregroundStyle(LittleLemonTheme.olive)
            .frame(maxWidth: 420)
            .padding(.horizontal, 28)
            .padding(.vertical, 32)
            .frame(maxWidth: .infinity)
        }
        .background(LittleLemonTheme.parchment.ignoresSafeArea())
    }
}

// MARK: - Xcode preview

#Preview {
    NavigationStack {
        AboutView()
    }
}
