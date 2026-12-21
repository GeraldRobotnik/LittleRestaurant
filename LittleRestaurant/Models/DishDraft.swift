import Foundation

struct DishDraft {
    var name = ""
    var category: String
    var price = ""
    var description = ""
    var imageName = "sf:fork.knife"

    private func trimmed(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var validPrice: Double? {
        let amount = trimmed(price).replacingOccurrences(of: ",", with: ".")
        guard amount.wholeMatch(of: /[0-9]+(?:\.[0-9]{1,2})?/) != nil,
              let value = Double(amount), value.isFinite, value > 0 else { return nil }
        return value
    }

    var errorMessage: String? {
        if trimmed(name).isEmpty { return "Enter a dish name." }
        if validPrice == nil { return "Enter a price above zero with up to two decimal places." }
        if trimmed(description).isEmpty { return "Add a description of the dish." }
        return nil
    }

    func makeDish() -> Dish? {
        guard errorMessage == nil, let validPrice else { return nil }
        return Dish(name: trimmed(name), category: category, price: validPrice,
                    description: trimmed(description), imageName: imageName)
    }
}
