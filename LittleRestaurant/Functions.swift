//
//  Functions.swift
//  LittleRestaurant
//
//  Created by Mark Basaldua on 11/30/26.
//

import Playgrounds

// MARK: - Swift practice with functions

// These calls print examples in the Xcode playground independently of the app UI.
#Playground {
    // Empty parentheses mean the caller passes no inputs.
    // Example 1: No parameters or return value.
    func printWelcome() {
        print("Hello Cohort 15")
    }

    printWelcome()

    // person is the parameter; the value "Mark" at the call site is the argument.
    // Example 2: One parameter and a String return value.
    func greet(person: String) -> String {
        return "Hello " + person + "!"
    }

    let message = greet(person: "Mark")
    print(message)

    // The type after -> describes the value returned to the caller.
    // Example 3: Two parameters and an Int return value.
    func add(number1: Int, number2: Int) -> Int {
        return number1 + number2
    }

    let result = add(number1: -2, number2: -6)
    print(result)

    // MARK: MiniChallenge 1 and PipeTrace

    // MiniChallenge 1: Return and print a personalized welcome.
    func welcomeStudent(name: String) -> String {
        return "Welcome, \(name)! Ready to learn Swift?"
    }

    // The function builds the string; the caller decides to print it.
    let welcomeMessage = welcomeStudent(name: "Mark")
    print(welcomeMessage)

    // Secondary example (PipeTrace): Return a message for a pipe segment.
    func pipeTraceMessage(segmentID: String) -> String {
        return "Pipe segment \(segmentID) is ready to review."
    }

    let segmentMessage = pipeTraceMessage(segmentID: "P-104")
    print(segmentMessage)

    // MARK: MiniChallenge 2 and PipeTrace

    // Check zero first because it also satisfies the later <= 15 condition.
    // MiniChallenge 2: Pick a delivery message based on the estimated time.
    func deliveryStatus(minutes: Int) -> String {
        if minutes == 0 {
            return "Your order is ready!"
        } else if minutes <= 15 {
            return "Almost there — ready in \(minutes) minutes."
        } else if minutes <= 45 {
            return "On its way — ready in \(minutes) minutes."
        } else {
            return "Running late. Estimated time: \(minutes) minutes."
        }
    }

    print(deliveryStatus(minutes: 0))
    print(deliveryStatus(minutes: 10))
    print(deliveryStatus(minutes: 30))
    print(deliveryStatus(minutes: 60))

    // Secondary example (PipeTrace): Pick a message based on the inspection date.
    // Check overdue and due today before the seven-day range.
    func inspectionStatus(segmentID: String, daysUntilInspection: Int) -> String {
        if daysUntilInspection < 0 {
            return "\(segmentID) is overdue for inspection."
        } else if daysUntilInspection == 0 {
            return "\(segmentID) is due for inspection today."
        } else if daysUntilInspection <= 7 {
            return "\(segmentID) is due for inspection this week."
        } else {
            return "\(segmentID) is due for inspection in \(daysUntilInspection) days."
        }
    }

    print(inspectionStatus(segmentID: "P-104", daysUntilInspection: -2))
    print(inspectionStatus(segmentID: "P-104", daysUntilInspection: 0))
    print(inspectionStatus(segmentID: "P-104", daysUntilInspection: 5))
    print(inspectionStatus(segmentID: "P-104", daysUntilInspection: 30))
}
