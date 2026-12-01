//
//  ifStatements.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/28/26.
//

/*
 IF, ELSE IF, AND ELSE
 
 -- Syntax --
 
 if condition1 {
    //this block runs if condition1 is true
 } else if condition2 {
    // this block runs if condition1 is false and condition2 is true
 } else {
    // This block runs when neither condition is true.
 }
 
 
 */
import Playgrounds

// MARK: - Swift practice with conditions

#Playground {
    
    
    // Example 1: A party at exactly capacity still fits because the check uses >.
    var guests:Int = 10
    
    let capacity = 10
    
    if guests > capacity {
        print("Over capacity")
    } else {
        print("We can seat this party")
        
    }
    
    /*
     Example 2: Check the highest rating threshold first.
     A rating of 4.2 skips the first branch and prints Good.
     
     
     
     */
    
    let rating:Double = 4.2
    
    if rating >= 4.5{
        print("excellent")
    } else if rating >= 3.5 {
        print("Good")
    } else {
        print("Needs improvement")
    }
    
/*
 Example 3: String equality is case-sensitive, so mike and Mike differ.
 */


    let userName = "mike"
    
if userName == "Mike" {
    print("welcome Mike")
}
else {
    print("unknown user")
}



// Example 4: Use if/else when choosing between the two price categories.

let price:Double = 12.0

if price > 10 {
    print("Premium")
} else {
    print("Regular")
    
}


// The ternary operator uses condition ? trueExpression : falseExpression.
// This repeats the decision above in a single expression.
price > 10 ? print("Premium") : print("Regular")
}
