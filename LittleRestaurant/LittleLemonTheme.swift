import SwiftUI

enum LittleLemonTheme {
    static let olive = Color(red: 0.16, green: 0.24, blue: 0.19)
    static let parchment = Color(red: 0.98, green: 0.96, blue: 0.91)
    static let brass = Color(red: 0.71, green: 0.56, blue: 0.30)
    static let ivory = Color(red: 1, green: 0.99, blue: 0.96)
    static let deepOlive = Color(red: 0.09, green: 0.15, blue: 0.12)
    static let heading = Font.system(.largeTitle, design: .serif)

    static func display(_ size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        .custom("Georgia", size: size, relativeTo: style)
    }
}
