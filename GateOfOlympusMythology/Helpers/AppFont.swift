import SwiftUI

enum AppFontStyle {
    case largeTitle
    case title
    case title2
    case body
    case callout
    case caption

    var size: CGFloat {
        switch self {
        case .largeTitle: return 34
        case .title: return 28
        case .title2: return 22
        case .body: return 17
        case .callout: return 10
        case .caption: return 13
        }
    }
}

extension Font {
    static func sfPro(_ style: AppFontStyle, weight: Font.Weight = .regular) -> Font {
        .system(size: style.size, weight: weight, design: .default)
    }
}

