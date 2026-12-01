//
//  Variables.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/25/26.
//

import Foundation
import Playgrounds

// MARK: - Swift practice with stored values

// Run this block in Xcode to see its print output. It is separate from the restaurant screens.
#Playground("Variables") {
    // var allows reassignment. Swift infers String from the first value.
    // String interpolation inserts the current value wherever the string is built.
    
    var restaurantName = "Little Lemon"
    print("Hello \(restaurantName)")

restaurantName = "Little Lemon Bistro"
    print("Now we are called \(restaurantName)")

    // let defines a constant. Use it when the value should stay the same.
    let city = "San Diego"
    // city = "New York" would fail because city is a constant.
    print("Our restaurant is located in \(city)")
    
    // String stores text. Compare the inferred type with the explicit : String.
    var specialDish = "Pasta"
    var menuSpecial: String = "Lemon Risotto"
    
    // Int stores whole numbers, such as table and seat counts.
    var availableTables = 5
    var patioSeats: Int = 4
    
    // Double stores numbers with fractional parts.
    var dishPrice = 100.95
    var dessertPrice: Double = 500.95
    
    // Bool stores true or false, useful for conditions and toggles.
    var isOpen = true
    var hasOutdoorSeating: Bool = true
}
