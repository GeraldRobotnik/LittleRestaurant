# MDI1 103 Class 3 Assignment 3

Canvas asks `DishListView` to show a horizontal category menu and filter dishes when a category is selected. The finished menu now includes All, Breakfast, Salads, Main Courses, Desserts, and Drinks.

## Implementation

- `selectedCategory` is view state. Tapping a category updates the selected chip and the visible dishes.
- `filteredDishes` returns the complete array for All and filters by `Dish.category` for each named category.
- The filtered result is rendered in the existing `LazyVGrid`; dish cards retain navigation to `DishDetailView`.
- The selected chip has a filled style. Other chips use an outlined style.

## Verification

- `xcodebuild -project LittleRestaurant.xcodeproj -scheme LittleRestaurant -destination 'platform=iOS Simulator,name=iPhone 18 Pro Max' build` succeeded.
- On the iPhone 18 Pro Max simulator, selecting Salads reduced the grid to Lemon Pepper Chicken Salad and Lemon Pepper Chickpea Salad.
- Screenshots and the assignment report are saved under the iCloud course folder `MDI1 103 - Week 3`.

## Course integration

The shared model lives in `Models/Dish.swift`. Each dish has a stable UUID for its lifetime, so filtering no longer relies on unique display names. The Session 4 welcome screen opens the grid through Visit Menu. More restaurant tools expands the earlier exercises.
