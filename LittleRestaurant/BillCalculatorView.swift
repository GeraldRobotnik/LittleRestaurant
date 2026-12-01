//
//  BillCalculatorView.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/30/26.
//

import SwiftUI

struct BillCalculatorView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var adults: Int
    @State private var children: Int
    @State private var applyDiscount = false

    private let adultPrice = 15.0
    private let childPrice = 10.0
    private let discountRate = 0.10
    private let taxRate = 0.08

    private var people: Int { adults + children }
    private var subtotal: Double { Double(adults) * adultPrice + Double(children) * childPrice }
    private var discount: Double { applyDiscount ? roundedToCents(subtotal * discountRate) : 0 }
    private var discountedSubtotal: Double { subtotal - discount }
    private var tax: Double { roundedToCents(discountedSubtotal * taxRate) }
    private var fee: Double { serviceFee(total: discountedSubtotal) }
    private var total: Double { discountedSubtotal + tax + fee }
    private var background: Color {
        colorScheme == .dark ? LittleLemonTheme.deepOlive : LittleLemonTheme.parchment
    }
    private var paper: Color {
        colorScheme == .dark ? LittleLemonTheme.olive : LittleLemonTheme.ivory
    }
    private var ink: Color {
        colorScheme == .dark ? LittleLemonTheme.parchment : LittleLemonTheme.olive
    }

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
                        Text("\(currency(adultPrice)) per adult · \(currency(childPrice)) per child")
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

            Section("Your Group") {
                Group {
                    Stepper("Adults: \(adults)", value: $adults, in: 1...20)
                    Stepper("Children: \(children)", value: $children, in: 0...20)
                    Toggle("Apply 10% discount", isOn: $applyDiscount)
                        .tint(colorScheme == .dark ? LittleLemonTheme.brass : LittleLemonTheme.olive)
                }
                .listRowBackground(paper)
            }

            Section("Breakdown") {
                Group {
                    LabeledContent("Subtotal", value: currency(subtotal))
                    LabeledContent("Discount", value: currency(discount == 0 ? 0 : -discount))
                    LabeledContent("Tax (8%)", value: currency(tax))
                    LabeledContent("Service fee", value: currency(fee))
                }
                .listRowBackground(paper)

                LabeledContent {
                    Text(currency(total))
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

            Section("Per Person") {
                Group {
                    LabeledContent("People", value: people.formatted())
                    LabeledContent("Each pays", value: currency(total / Double(people)))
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

    private func currency(_ amount: Double) -> String {
        amount.formatted(.currency(code: "USD"))
    }
}

// MiniChallenge 3: Calculate the tiered service fee and format a sample bill.
func serviceFee(total: Double) -> Double {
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

func finalBill(total: Double) -> String {
    let fee = serviceFee(total: total)
    return String(format: "Bill: $%.2f + fee: $%.2f = $%.2f", total, fee, total + fee)
}

private func roundedToCents(_ amount: Double) -> Double {
    (amount * 100).rounded() / 100
}

#Preview {
    NavigationStack {
        BillCalculatorView()
    }
}
