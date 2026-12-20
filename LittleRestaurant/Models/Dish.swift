import Foundation

/// Data for one restaurant dish. Class 1 exercise: model a dish with a struct.
struct Dish: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let price: Double
    let description: String
    let imageName: String
}
