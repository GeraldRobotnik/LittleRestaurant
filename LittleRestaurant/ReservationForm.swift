//
//  ReservationForm.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/25/26.
//

import SwiftUI

struct ReservationForm: View {
    // MARK: - Appearance and form state

    // Environment values come from SwiftUI, including the active light or dark mode.
    @Environment(\.colorScheme) private var colorScheme

    // @State stores editable values. A binding such as $userName lets a control write back to state.
    @State private var userName = ""
    @State private var phoneNumber = ""
    @State private var adults = 1
    @State private var children = 0
    @State private var occasion = ""
    @State private var outdoorSeating = false
    @State private var showingReviewConfirmation = false

    // MARK: - Validation

    // Computed properties derive validity from the current input when SwiftUI updates the view.
    private var hasName: Bool {
        !userName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // Count digits so common formatting characters do not count toward the minimum.
    private var hasValidPhoneNumber: Bool {
        phoneNumber.filter(\.isNumber).count >= 10
    }

    // MARK: - Reservation form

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
            // Form sections group inputs and display the feedback alongside them.
            Section("Reservation Details") {
                TextField("Name", text: $userName)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled(true)

                TextField("Phone number", text: $phoneNumber)
                    .textContentType(.telephoneNumber)
                // This compile-time check keeps the iOS keyboard modifier platform-specific.
                #if os(iOS)
                    .keyboardType(.phonePad)
                #endif

                // The first matching branch determines which phone message appears.
                if phoneNumber.isEmpty {
                    Text("Phone number is required.")
                        .font(.footnote)
                        .foregroundStyle(.red)
                } else if !hasValidPhoneNumber {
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
                // Pass the current counts so the guest can start an estimate without re-entering them.
                NavigationLink("Estimate your bill") {
                    BillCalculatorView(adults: adults, children: children)
                }

                // These are independent conditions. A large party with children can see both notes.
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

            // The summary reads the same state as the inputs, so edits appear here immediately.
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

            // Valid details enable the local review action. This form does not send a booking.
            Section {
                Button {
                    showingReviewConfirmation = true
                } label: {
                    Label("Review Reservation", systemImage: "checkmark.circle")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .disabled(!hasName || !hasValidPhoneNumber)
            } footer: {
                if !hasName {
                    Text("Enter your name to review the reservation.")
                }
            }
        }
        // Play the success haptic when the alert opens. Dismissing it produces no feedback.
        .sensoryFeedback(trigger: showingReviewConfirmation) { _, isShowing in
            isShowing ? .success : nil
        }
        .alert("Reservation details verified", isPresented: $showingReviewConfirmation) {
            Button("Done", role: .cancel) {}
        } message: {
            Text("Your details are ready to submit. This demo checks your details on this device.")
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

    // MARK: - Reusable summary row

    // HStack uses Spacer to push the value to the opposite side of the label.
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

// MARK: - Xcode preview

#Preview {
    NavigationStack {
        ReservationForm()
    }
}
