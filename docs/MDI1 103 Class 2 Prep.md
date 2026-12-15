# MDI1 103 — Class 2 Prep

## Class 1 review (Saturday, Dec 12)

Canvas covered arrays and dictionaries: ordered collections, key/value lookups, iteration, and organizing data. Class 1's graded build is `DishDetailView`: model one dish with `name`, `category`, `price`, `description`, and `imageName`, then render it in a scrollable SwiftUI detail screen.

**Project status:** `Dish` and `DishDetailView` are implemented and linked from the Little Lemon menu. The iOS Simulator build succeeded and the app launched on iPhone 18 Pro Max.

## Class 2 — what to expect

Canvas learning outcomes:

- Inheritance and code reuse
- Subclasses, method overrides, and polymorphism
- Encapsulation and maintainable code organization

Supplemental material also covers SwiftUI `@State` vs `@Binding`, with a video and [Apple's passing data with bindings guide](https://developer.apple.com/tutorials/app-dev-training/passing-data-with-bindings).

A useful mental model for `@State`/`@Binding`: the view that owns a value stores it in `@State`; a child that needs to read and change that same value receives a `@Binding`.

## Class 2 Assignment 2 — DishListView

Assignment 2 asks for an array of at least eight `Dish` values, using the five categories Breakfast, Salads, Main Courses, Desserts, and Drinks. The build now contains 10 dishes (two per category) in `DishListView.swift`; each row opens the existing `DishDetailView`. The list is linked from the home menu.

The iPhone Simulator build succeeded, and I verified the five sections and a dish-to-detail navigation in Device Hub. The assignment submission draft and simulator evidence are saved in the course iCloud folder under `MDI1 103 - Week 2`.

## Bring to class

- Open `LittleRestaurant.xcodeproj`; the active scheme and simulator are LittleRestaurant / iPhone 18 Pro Max.
- The Class 1 detail screen is available from the home menu under **Featured Dish**.
- Be ready to explain when state belongs to a parent vs when a child needs a binding, and how a subclass can override inherited behavior.
- After class, capture the required assignment evidence and finish `DishListView` before Class 3.
