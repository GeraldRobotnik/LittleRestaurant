#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
xcrun swiftc -swift-version 6 LittleRestaurant/Models/Dish.swift LittleRestaurant/Models/DishDraft.swift Tests/DishDraftTests.swift -o "$dir/check"
"$dir/check"
