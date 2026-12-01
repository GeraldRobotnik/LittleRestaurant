//
//  ReservationForm.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/25/26.
//

import SwiftUI

struct ReservationForm: View {
    @Environment(\.colorScheme) private var colorScheme

    @State private var userName = ""
    @State private var phoneNumber = ""
    @State private var adults = 1
    @State private var children = 0
    @State private var occasion = ""
    @State private var outdoorSeating = false

    var body: some View {
        Form {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Image("LittleLemonLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 200)
                        .accessibilityLabel("Little Lemon")

                    Text("Reservation form")
                        .font(.system(.title3, design: .serif))
                }
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(LittleLemonTheme.olive)
                .listRowBackground(LittleLemonTheme.parchment)
            }
//reservation details
            Section("Reservation Details") {
                TextField("Name", text: $userName)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled(true)

                TextField("Phone number", text: $phoneNumber)
                    .textContentType(.telephoneNumber)
                #if os(iOS)
                    .keyboardType(.phonePad)
                #endif

                if phoneNumber.isEmpty {
                    Text("Phone number is required.")
                        .font(.footnote)
                        .foregroundStyle(.red)
                } else if phoneNumber.filter(\.isNumber).count < 10 {
                    Text("Enter at least 10 digits.")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                } else {
                    Text("Looks good!")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }

                Stepper("Adults: \(adults)", value: $adults, in: 1...10)
                Stepper("Children: \(children)", value: $children, in: 0...5)
                NavigationLink("Estimate your bill") {
                    BillCalculatorView(adults: adults, children: children)
                }

                if adults + children >= 8 {
                    Text("Large group — we'll do our best to accommodate you; please call ahead.")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                }
                if children > 0 {
                    Text("High chairs are available on request.")
                }

                TextField("Occasion (Birthday, Anniversary, etc.)", text: $occasion)
                Toggle("Outdoor seating", isOn: $outdoorSeating)
            }

            Section("Reservation Summary") {
                VStack(spacing: 12) {
                    summaryRow("Name", value: userName)
                    summaryRow("Phone number", value: phoneNumber)
                    summaryRow("Adults", value: String(adults))
                    summaryRow("Children", value: String(children))
                    summaryRow("Occasion", value: occasion)
                    summaryRow("Outdoor seating", value: outdoorSeating ? "Yes" : "No")
                }
                .padding(.vertical, 6)
            }
        }
        .scrollDismissesKeyboard(.immediately)
        .scrollContentBackground(.hidden)
        .background {
            if colorScheme == .light {
                LittleLemonTheme.parchment.ignoresSafeArea()
            }
        }
        .tint(colorScheme == .light ? LittleLemonTheme.olive : LittleLemonTheme.parchment)
        .navigationTitle("Reserve a Table")
    }

    private func summaryRow(_ label: String, value: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(label)
                .foregroundStyle(.secondary)
            Spacer(minLength: 0)
            Text(value.isEmpty ? "—" : value)
                .multilineTextAlignment(.trailing)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    NavigationStack {
        ReservationForm()
    }
}
