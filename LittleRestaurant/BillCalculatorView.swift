//
//  BillCalculatorView.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/30/26.
//

import SwiftUI

// MARK: - Bill calculator screen

struct BillCalculatorView: View {
    @Environment(\.colorScheme) private var colorScheme
    // These inputs belong to the calculator, so editing an estimate leaves the reservation alone.
    @State private var adults: Int
    @State private var children: Int
    @State private var applyDiscount = false

    // A single computed estimate keeps the breakdown tied to the current controls.
    private var bill: BillEstimate {
        BillEstimate(adults: adults, children: children, applyDiscount: applyDiscount)
    }

    // The same palette provides legible surfaces and text in light and dark mode.
    private var background: Color {
        colorScheme == .dark ? LittleLemonTheme.deepOlive : LittleLemonTheme.parchment
    }
    private var paper: Color {
        colorScheme == .dark ? LittleLemonTheme.olive : LittleLemonTheme.ivory
    }
    private var ink: Color {
        colorScheme == .dark ? LittleLemonTheme.parchment : LittleLemonTheme.olive
    }

    // Home uses the defaults. The reservation link supplies both counts explicitly.
    // _adults and _children initialize the State wrappers when the view first appears.
    init(adults: Int = 3, children: Int = 0) {
        _adults = State(initialValue: adults)
        _children = State(initialValue: children)
    }

    var body: some View {
        Form {
            Section {
                Label {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Little Lemon")
                            .font(LittleLemonTheme.display(24, relativeTo: .title2))
                        Text("\(currency(BillEstimate.adultPrice)) per adult · \(currency(BillEstimate.childPrice)) per child")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } icon: {
                    Image(systemName: "fork.knife")
                        .font(.title)
                        .foregroundStyle(LittleLemonTheme.brass)
                        .accessibilityHidden(true)
                }
                .padding(.vertical, 10)
                .listRowBackground(paper)
            }

            // The steppers constrain counts. A dollar-sign binding updates the matching state value.
            Section("Your Group") {
                Group {
                    Stepper("Adults: \(adults)", value: $adults, in: 1...20)
                    Stepper("Children: \(children)", value: $children, in: 0...20)
                    Toggle("Apply discount", isOn: $applyDiscount)
                        .tint(colorScheme == .dark ? LittleLemonTheme.brass : LittleLemonTheme.olive)
                }
                .listRowBackground(paper)
            }

            // LabeledContent pairs each charge label with a formatted amount.
            Section("Breakdown") {
                Group {
                    LabeledContent("Subtotal", value: currency(bill.subtotal))
                    LabeledContent(applyDiscount ? "Discount (\(bill.discountRate.formatted(.percent)))" : "Discount",
                                   value: currency(bill.discount == 0 ? 0 : -bill.discount))
                    LabeledContent("Tax (8%)", value: currency(bill.tax))
                    LabeledContent("Service fee", value: currency(bill.fee))
                }
                .listRowBackground(paper)

                LabeledContent {
                    Text(currency(bill.total))
                        .monospacedDigit()
                } label: {
                    Text("Total")
                }
                .font(LittleLemonTheme.display(21, relativeTo: .title3))
                .foregroundStyle(LittleLemonTheme.parchment)
                .padding(.vertical, 4)
                .listRowBackground(LittleLemonTheme.olive)
            }
            .monospacedDigit()

            // Divide across the whole party, including children.
            Section("Per Person") {
                Group {
                    LabeledContent("People", value: bill.people.formatted())
                    LabeledContent("Each pays", value: currency(bill.perPerson))
                        .fontWeight(.semibold)
                }
                .listRowBackground(paper)
            }
            .monospacedDigit()
        }
        .foregroundStyle(ink)
        .tint(ink)
        .scrollContentBackground(.hidden)
        .background(background.ignoresSafeArea())
        .navigationTitle("Bill Calculator")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Currency formatting belongs in the view. The estimate works with numeric amounts.
    private func currency(_ amount: Double) -> String {
        amount.formatted(.currency(code: "USD"))
    }
}

// MARK: - Pricing model

// The struct groups immutable inputs with the computed amounts they produce.
struct BillEstimate {
    static let adultPrice = 15.0
    static let childPrice = 10.0

    let adults: Int
    let children: Int
    let applyDiscount: Bool

    var people: Int { adults + children }
    var subtotal: Double { Double(adults) * Self.adultPrice + Double(children) * Self.childPrice }

    // The toggle controls eligibility. The original subtotal determines the discount tier.
    var discountRate: Double {
        guard applyDiscount else { return 0 }
        return subtotal >= 100 ? 0.20 : 0.10
    }

    var discount: Double { roundedToCents(subtotal * discountRate) }
    // Apply tax and service fee to the amount remaining after the discount.
    var taxableSubtotal: Double { subtotal - discount }
    var tax: Double { roundedToCents(taxableSubtotal * 0.08) }
    var fee: Double { serviceFee(total: taxableSubtotal) }
    var total: Double { roundedToCents(taxableSubtotal + tax + fee) }

    // Guard against division by zero if a caller constructs an estimate for an empty party.
    var perPerson: Double {
        guard people > 0 else { return 0 }
        return roundedToCents(total / Double(people))
    }
}

// MARK: - MiniChallenge 3

// MiniChallenge 3: Calculate the tiered service fee and format a sample bill.
func serviceFee(total: Double) -> Double {
    // Each ..< range excludes its upper limit. Exactly $20, $50, and $100 enter the next tier.
    switch total {
    case ..<20:
        return 0
    case ..<50:
        return roundedToCents(total * 0.10)
    case ..<100:
        return roundedToCents(total * 0.15)
    default:
        return roundedToCents(total * 0.20)
    }
}

// Compose functions by calling serviceFee here. String formatting produces two decimal places.
func finalBill(total: Double) -> String {
    let fee = serviceFee(total: total)
    return String(format: "Bill: $%.2f + fee: $%.2f = $%.2f", total, fee, total + fee)
}

// Multiply to round in cents, then divide back to dollars.
private func roundedToCents(_ amount: Double) -> Double {
    (amount * 100).rounded() / 100
}

// MARK: - Xcode preview

#Preview {
    NavigationStack {
        BillCalculatorView()
    }
}
