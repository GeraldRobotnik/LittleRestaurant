import Playgrounds

#Playground("Class 2: Arrays") {
    var drinks = ["Sparkling Water", "Mint Lemonade", "Espresso"]
    print("Starting count: \(drinks.count)")

    drinks.append("Iced Tea")
    drinks.insert("Orange Juice", at: 1)
    let removedDrink = drinks.remove(at: 0)

    print("Removed: \(removedDrink)")
    print("Final count: \(drinks.count)")

    for drink in drinks {
        print(drink)
    }
}
