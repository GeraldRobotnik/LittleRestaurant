//
//  Dictionaries.swift
//  LittleRestaurant
//
//  Created by Leo Miranda on 12/7/26.
//

/*
 ----- DICTIONARIES -----
 Unordered collection that stores key-value pairs.
 Each key must be unique.
 Keys and values can be any type, but all keys must share the same type and
 all values must share the same type.

 -- Syntax --

 var/let dictionaryName:[keyType: ValueType] = [
    key1: value1,
    key2: value2,
    key3: value3,
    ...
 ]

 */

// Lecture notes: A colon pairs each key with its value. Commas separate the pairs.
// The type annotation uses the same key-then-value order: [KeyType: ValueType].

// Use var when you need to add, update, or remove entries. Use let for a fixed dictionary.

// [String] describes a String array. [Int: String] describes a dictionary
// with integer keys and string values. Use the key to look up its value.

import Playgrounds

// On-screen array sketch: var test = ["leo", "red", 84, "15"]
// Index 0: "leo" (String). Index 1: "red" (String).
// Index 2: 84 (Int). Index 3: "15" (String because it is quoted).

// Next sketch: ["name": "leo", "favoriteColor": "red"]
// The keys give each value a label. Both keys and both values are Strings.

#Playground {
    print("----- DICTIONARIES -----")

    // String Values
    let studentInformation:[String:String] = [
        "firstName": "Leo",
        "lastName": "Miranda",
        "cohort": "15",
        "email": "lmiranda@sdgku.edu"
    ]
    // [String:String] requires String values. Quoting 15 fixes the Int type error.

    print(studentInformation)

    // Accessing values
    print(studentInformation["firstName"])
    // A lookup returns String?. A matching key gives Optional("Leo").
    // A missing or misspelled key returns nil.
    print(studentInformation["firstName"]!)
    // Force unwrapping prints Leo when the key exists and traps if it is missing.
    // nullish coalescing operator
    print(studentInformation["firstName"] ?? "Not found")
    // In Swift, this is called the nil-coalescing operator. It uses the fallback only for nil.

    // Example 2
    let courseInformation:[String:String] = [
        "courseName": "iOS Development",
        "courseCode": "MDI1-102",
        "schedule": "Mon-Thu 5 PM"
    ]
    // A colon separates the key and value types in [String:String].

    print(courseInformation["courseName"] ?? "Not found")
    print(courseInformation["courseCode"]!)
    // Both print plain Strings. Only ?? handles a missing key.

    // Int values
    var servingsAvailable:[String:Int] = [
        "Pizza": 12,
        "Pasta": 7,
        "Salad": 8
    ]
    // Dish names are String keys. Serving counts are Int values.

    print(servingsAvailable)
    // Printed key order can differ from the literal because the dictionary is unordered.

    print("\n-- Add Item --")
    // Add an item
    servingsAvailable["Soup"] = 4
    // Assigning an unused key inserts a new pair.

    print(servingsAvailable)

    print("\n-- Update Item --")
    servingsAvailable["Pizza"] = 10
    print(servingsAvailable)
    // Assigning an existing key changes its value from 12 to 10.

    print("\n-- Remove Item --")
    servingsAvailable["Soup"] = nil
    print(servingsAvailable)
    // Assigning nil through the subscript removes the Soup key and its value.

    // .count
    print("Today we have \(servingsAvailable.count) dishes in the stock")
    // count gives the number of dishes (3). The serving counts sum to 25.

    // Get all keys .keys
    print(servingsAvailable.keys)

    // Get all values .values
    print(servingsAvailable.values)
    // The keys are dish names. The values are their remaining serving counts.

    // forEach
    var total = 0
    servingsAvailable.forEach { key, value in
        total += value
    }
    print(total)
    // The loop adds the individual servings (10 + 7 + 8) before clearing the dictionary.

    // Remove all items
    servingsAvailable.removeAll()
    print(servingsAvailable)
    // Swift displays an empty dictionary as [:].
}
