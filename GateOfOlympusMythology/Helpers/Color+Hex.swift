import SwiftUI

extension Color {
    init(hex: String, alpha: Double = 1.0) {
        let sanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
            .uppercased()

        let rgb: UInt64
        switch sanitized.count {
        case 3:
            let expanded = sanitized.map { "\($0)\($0)" }.joined()
            rgb = UInt64(expanded, radix: 16) ?? 0
        case 5:
            let padded = sanitized + String(sanitized.last ?? "F")
            rgb = UInt64(padded, radix: 16) ?? 0
        case 6:
            rgb = UInt64(sanitized, radix: 16) ?? 0
        case 8:
            rgb = UInt64(String(sanitized.prefix(6)), radix: 16) ?? 0
        default:
            rgb = 0
        }

        let red = Double((rgb & 0xFF0000) >> 16) / 255.0
        let green = Double((rgb & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0

        self = Color(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}
