//
//  Variables.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/25/26.
//

import Foundation
import Playgrounds

#Playground("Variables") {
    //variable - change
    
    var restaurantName = "Little Lemon"
    print("Hello \(restaurantName)")

restaurantName = "Little Lemon Bistro"
    print("Now we are called \(restaurantName)")

    // constansts - let
    let city = "San Diego"
    //city = "New York" // Error cannot assign a value to a const
    print("Our restaurant is located in \(city)")
    
    // String - text
    var specialDish = "Pasta"
    var menuSpecial: String = "Lemon Risotto"
    
    // Integer
    var availableTables = 5
    var patioSeats: Int = 4
    
    //Double
    var dishPrice = 100.95
    var dessertPrice: Double = 500.95
    
    // Booleans
    var isOpen = true
    var hasOutdoorSeating: Bool = true
}
