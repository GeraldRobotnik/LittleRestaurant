//
//  ifStatements.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/28/26.
//

/*
 ------ IF STATEMENTS -----
 
 -- Syntax --
 
 if condition1 {
    //this block runs if condition1 is true
 } else if condition2 {
    // this block runs if condition1 is false and condition2 is true
 } else {
 //this block runs if non of the above conditions are true
 }
 
 
 */
import Playgrounds

#Playground {
    
    
    var guests:Int = 10
    
    let capacity = 10
    
    if guests > capacity {
        print("Over capacity")
    } else {
        print("We can seat this party")
        
    }
    
    /*
     Example 2
     rating >= 4.5 - excellent
     rating >= 3.5 - good
     
     Need Improvement
     
     
     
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
 example 3
 */


    let userName = "mike"
    
if userName == "Mike" {
    print("welcome Mike")
}
else {
    print("unknown user")
}



//exxample 4

let price:Double = 12.0

if price > 10 {
    print("Premium")
} else {
    print("Regular")
    
}


// ternary operator
price > 10 ? print("Premium") : print("Regular")
}
