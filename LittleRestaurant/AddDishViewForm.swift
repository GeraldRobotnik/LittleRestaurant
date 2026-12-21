import SwiftUI

struct AddDishViewForm: View {
    @Environment(\.dismiss) private var dismiss
    @State private var draft: DishDraft
    @State private var attemptedSave = false
    let categories: [String]
    let onSave: (Dish) -> Void

    init(categories: [String], initialCategory: String, onSave: @escaping (Dish) -> Void) {
        self.categories = categories
        self.onSave = onSave
        let category = categories.contains(initialCategory) ? initialCategory : "Main Courses"
        _draft = State(initialValue: DishDraft(category: category))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Dish details") {
                    TextField("Dish name", text: $draft.name)
                    Picker("Category", selection: $draft.category) {
                        ForEach(categories, id: \.self) { Text($0) }
                    }
                    HStack {
                        Text("Price (USD)")
                        TextField("0.00", text: $draft.price)
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                    }
                    TextField("Description", text: $draft.description, axis: .vertical)
                        .lineLimit(2...5)
                }
                if attemptedSave, let message = draft.errorMessage {
                    Label(message, systemImage: "exclamationmark.circle.fill")
                        .foregroundStyle(.red)
                }
                Section("Menu image") {
                    Picker("Image", selection: $draft.imageName) {
                        Text("Restaurant icon").tag("sf:fork.knife")
                        Text("Shrimp bowl").tag("LemonPepperShrimpBowl")
                        ForEach(DishListView.menuDishes) { dish in
                            Text(dish.name).tag(dish.imageName)
                        }
                    }
                    if draft.imageName.hasPrefix("sf:") {
                        Image(systemName: "fork.knife")
                            .font(.largeTitle)
                            .frame(maxWidth: .infinity, minHeight: 88)
                    } else {
                        Image(draft.imageName)
                            .resizable().scaledToFit().frame(height: 145)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(LittleLemonTheme.parchment)
            .foregroundStyle(LittleLemonTheme.olive)
            .navigationTitle("Add Dish")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                }
            }
        }
        .tint(LittleLemonTheme.olive)
    }

    private func save() {
        attemptedSave = true
        guard let dish = draft.makeDish() else { return }
        onSave(dish)
        dismiss()
    }
}
