import Foundation

enum BeastHead: String, CaseIterable, Codable, Hashable {
    case lion
    case eagle
    case snake
    case goat
    case dragon

    var title: String {
        switch self {
        case .lion: return "Lion"
        case .eagle: return "Eagle"
        case .snake: return "Snake"
        case .goat: return "Goat"
        case .dragon: return "Dragon"
        }
    }

    var iconAsset: String { "beast_head_icon_\(rawValue)" }
    var previewAsset: String { "beast_head_\(rawValue)" }

    var nameSyllable: String {
        switch self {
        case .lion: return "Leo"
        case .eagle: return "Aero"
        case .snake: return "Serp"
        case .goat: return "Capri"
        case .dragon: return "Draco"
        }
    }

    var auraText: String {
        switch self {
        case .lion: return "thunderous roar"
        case .eagle: return "sky-sharp vision"
        case .snake: return "silent precision"
        case .goat: return "unyielding will"
        case .dragon: return "ancient flame"
        }
    }
}

enum BeastBody: String, CaseIterable, Codable, Hashable {
    case goat
    case dragon
    case fish

    var title: String {
        switch self {
        case .goat: return "Goat"
        case .dragon: return "Dragon"
        case .fish: return "Fish"
        }
    }

    var iconAsset: String { "beast_body_icon_\(rawValue)" }

    var previewAsset: String {
        switch self {
        case .dragon: return "beast_body_reptile"
        case .fish: return "beast_body_water"
        case .goat: return "beast_body_land"
        }
    }

    var nameSyllable: String {
        switch self {
        case .goat: return "ra"
        case .dragon: return "quin"
        case .fish: return "mar"
        }
    }

    var habitatText: String {
        switch self {
        case .goat: return "misty mountain ridges"
        case .dragon: return "volcanic highlands"
        case .fish: return "moonlit abyssal waters"
        }
    }
}

enum BeastTail: String, CaseIterable, Codable, Hashable {
    case scorpion
    case fish
    case fire
    case snake
    case feathers

    var title: String {
        switch self {
        case .scorpion: return "Scorpion"
        case .fish: return "Fish"
        case .fire: return "Fire"
        case .snake: return "Snake"
        case .feathers: return "Feathers"
        }
    }

    var iconAsset: String { "beast_tail_icon_\(rawValue)" }
    var previewAsset: String { "beast_tail_\(rawValue)" }

    var nameSyllable: String {
        switch self {
        case .scorpion: return "scorpia"
        case .fish: return "thys"
        case .fire: return "pyra"
        case .snake: return "nox"
        case .feathers: return "pluma"
        }
    }

    var weaknessText: String {
        switch self {
        case .scorpion: return "the hymn of celestial harps"
        case .fish: return "dry winds of the upper cliffs"
        case .fire: return "silver rain at dawn"
        case .snake: return "sunlit mirrors"
        case .feathers: return "the silence of eclipsed skies"
        }
    }
}

struct BeastCreature: Identifiable, Codable, Hashable {
    let id: UUID
    let createdAt: Date
    let head: BeastHead
    let body: BeastBody
    let tail: BeastTail
    let name: String
    let description: String
}

enum BeastGenerator {
    static func make(head: BeastHead, body: BeastBody, tail: BeastTail) -> BeastCreature {
        let rawName = "\(head.nameSyllable)\(body.nameSyllable)\(tail.nameSyllable)"
        let normalizedName = rawName.prefix(1).uppercased() + rawName.dropFirst()

        let text = "Dwells in the \(body.habitatText). Known for its \(head.auraText) and fears \(tail.weaknessText)."

        return BeastCreature(
            id: UUID(),
            createdAt: Date(),
            head: head,
            body: body,
            tail: tail,
            name: normalizedName,
            description: text
        )
    }
}

enum BeastRepository {
    private static let storageKey = "forge_saved_beasts_v1"

    static func load() -> [BeastCreature] {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let creatures = try? JSONDecoder().decode([BeastCreature].self, from: data)
        else {
            return []
        }
        return creatures.sorted { $0.createdAt > $1.createdAt }
    }

    static func save(_ creatures: [BeastCreature]) {
        guard let data = try? JSONEncoder().encode(creatures) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
