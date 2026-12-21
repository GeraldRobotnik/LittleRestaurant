// Run from the project root with the command in Tests/run.sh.
import Foundation

@main
struct DishDraftTests {
    static func main() {
        var draft = DishDraft(category: "Main Courses")
        precondition(draft.makeDish() == nil)
        draft.name = "  Lemon Garlic Shrimp Bowl "
        draft.description = " Shrimp with lemon, garlic and rice. "
        for invalid in ["", "0", "-1", "1.111", "1e4", "NaN", "1..2", "free", "  "] {
            draft.price = invalid
            precondition(draft.makeDish() == nil, invalid)
        }
        for valid in ["19", "19.5", "19.50", "19,50"] {
            draft.price = valid
            precondition(draft.makeDish() != nil)
        }
        draft.imageName = "LemonPepperShrimpBowl"
        let dish = draft.makeDish()!
        precondition(dish.name == "Lemon Garlic Shrimp Bowl" && dish.price == 19.5)
        precondition(dish.description == "Shrimp with lemon, garlic and rice.")
        precondition(dish.imageName == draft.imageName && dish.category == draft.category)
        precondition(dish.id != draft.makeDish()!.id)
        draft.description = "  "
        precondition(draft.makeDish() == nil)
        draft.description = "Rice"
        draft.name = "\n "
        precondition(draft.makeDish() == nil)
        print("PASS: required fields, price validation, trimming, unique IDs and saved dish data")
    }
}
