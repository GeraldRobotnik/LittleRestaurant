# MDI1 103 — Class 2 Prep

## Class 1 review (Saturday, Dec 12)

Canvas covered arrays and dictionaries: ordered collections, key/value lookups, iteration, and organizing data. Class 1's graded build is `DishDetailView`: model one dish with `name`, `category`, `price`, `description`, and `imageName`, then render it in a scrollable SwiftUI detail screen.

**Project status:** `Dish` and `DishDetailView` are implemented and linked from the Little Lemon menu. The detail view supports bundled dish photos and displays the category, name, formatted price, and description.

## Class 2 — what to expect

Canvas learning outcomes:

- Inheritance and code reuse
- Subclasses, method overrides, and polymorphism
- Encapsulation and maintainable code organization

Supplemental material also covers SwiftUI `@State` vs `@Binding`, with a video and [Apple's passing data with bindings guide](https://developer.apple.com/tutorials/app-dev-training/passing-data-with-bindings).

A useful mental model for `@State`/`@Binding`: the view that owns a value stores it in `@State`; a child that needs to read and change that same value receives a `@Binding`.

## Class 2 Assignment 2 — DishListView

Assignment 2 asks for at least eight `Dish` values across Breakfast, Salads, Main Courses, Desserts, and Drinks. `DishListView.swift` now contains 10 lemon-themed dishes, two per category, and displays them in a two-column `LazyVGrid`. Every card shows a dish photo, category, name, description, and USD price. Tapping a card passes its `Dish` value to `DishDetailView` through `NavigationLink`.

The cards use compact, 104-point image areas with `.resizable()`, `.scaledToFill()`, a fixed frame, and `.clipped()`. The photo assets are included in `Assets.xcassets`; AI-generated food photos are disclosed in the assignment report. A plus button adds a Lemon Pepper Shrimp Bowl daily special to the `@State` array once.

The updated iOS Simulator build succeeded and launched on iPhone 18 Pro Max. The revised assignment report and current grid/detail screenshots are saved under `MDI1 103 - Week 2` in the course iCloud folder.

## Bring to class

- Open `LittleRestaurant.xcodeproj`; the active scheme and simulator are LittleRestaurant / iPhone 18 Pro Max.
- The Class 1 detail screen is available from the home menu under **Featured Dish**.
- Be ready to explain when state belongs to a parent vs when a child needs a binding, and how a subclass can override inherited behavior.
- Assignment 2 is ready for resubmission after the revised document is uploaded in Canvas.
