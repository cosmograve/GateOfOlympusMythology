import Foundation

enum DominantTrait: String, CaseIterable, Hashable {
    case wise = "Wise"
    case passionate = "Passionate"
    case fearless = "Fearless"
    case cunning = "Cunning"
    case righteous = "Righteous"
    case visionary = "Visionary"

    var iconName: String {
        switch self {
        case .wise: return "brain.head.profile"
        case .passionate: return "heart.fill"
        case .fearless: return "shield.lefthalf.filled"
        case .cunning: return "eye.fill"
        case .righteous: return "scalemass.fill"
        case .visionary: return "sparkles"
        }
    }
}

struct GodProfile: Hashable {
    let id: String
    let name: String
    let titleSymbol: String
    let assetName: String
    let description: String
}

enum DivinePatronEngine {
    static let allGods: [GodProfile] = [
        GodProfile(id: "zeus", name: "Zeus", titleSymbol: "⚡", assetName: "god_zeus", description: "King of the gods; god of sky, thunder, and justice."),
        GodProfile(id: "hera", name: "Hera", titleSymbol: "👑", assetName: "god_hera", description: "Queen of the gods; goddess of marriage and family."),
        GodProfile(id: "poseidon", name: "Poseidon", titleSymbol: "🌊", assetName: "god_poseidon", description: "God of the sea, earthquakes, and horses."),
        GodProfile(id: "demeter", name: "Demeter", titleSymbol: "🌾", assetName: "god_demeter", description: "Goddess of agriculture, harvest, and fertility."),
        GodProfile(id: "athena", name: "Athena", titleSymbol: "🦉", assetName: "god_athena", description: "Goddess of wisdom, warfare, and crafts."),
        GodProfile(id: "apollo", name: "Apollo", titleSymbol: "☀️", assetName: "god_apollo", description: "God of sun, music, prophecy, and healing."),
        GodProfile(id: "artemis", name: "Artemis", titleSymbol: "🌙", assetName: "god_artemis", description: "Goddess of the hunt, wilderness, and the moon."),
        GodProfile(id: "ares", name: "Ares", titleSymbol: "🛡️", assetName: "god_ares", description: "God of war and violence."),
        GodProfile(id: "aphrodite", name: "Aphrodite", titleSymbol: "💖", assetName: "god_aphrodite", description: "Goddess of love, beauty, and desire."),
        GodProfile(id: "hephaestus", name: "Hephaestus", titleSymbol: "🔥", assetName: "god_hephaestus", description: "God of fire, metalworking, and craftsmanship."),
        GodProfile(id: "hermes", name: "Hermes", titleSymbol: "🪽", assetName: "god_hermes", description: "Messenger god; god of travel, trade, and thieves."),
        GodProfile(id: "dionysus", name: "Dionysus", titleSymbol: "🍇", assetName: "god_dionysus", description: "God of wine, festivity, and ecstasy."),
        GodProfile(id: "hades", name: "Hades", titleSymbol: "🖤", assetName: "god_hades", description: "Ruler of the Underworld; god of the dead."),
        GodProfile(id: "persephone", name: "Persephone", titleSymbol: "🌸", assetName: "god_persephone", description: "Queen of the Underworld; goddess of spring and renewal."),
        GodProfile(id: "hestia", name: "Hestia", titleSymbol: "🏠", assetName: "god_hestia", description: "Goddess of the hearth, home, and family."),
        GodProfile(id: "helios", name: "Helios", titleSymbol: "🌞", assetName: "god_helios", description: "Titan god of the sun (often conflated with Apollo)."),
        GodProfile(id: "selene", name: "Selene", titleSymbol: "🌌", assetName: "god_selene", description: "Titan goddess of the moon."),
        GodProfile(id: "eros", name: "Eros", titleSymbol: "🏹", assetName: "god_eros", description: "God of love and attraction (son of Aphrodite)."),
        GodProfile(id: "nike", name: "Nike", titleSymbol: "🏆", assetName: "god_nike", description: "Goddess of victory."),
        GodProfile(id: "pan", name: "Pan", titleSymbol: "🌿", assetName: "god_pan", description: "God of shepherds, flocks, and wild nature.")
    ]

    static func patron(for birthDate: Date, trait: DominantTrait) -> GodProfile {
        let candidates = pool(for: trait)
        let index = daySeed(from: birthDate) % candidates.count
        return candidates[index]
    }

    private static func pool(for trait: DominantTrait) -> [GodProfile] {
        switch trait {
        case .wise:
            return byIds(["athena", "apollo", "hestia", "selene", "demeter", "hermes"])
        case .passionate:
            return byIds(["aphrodite", "eros", "dionysus", "apollo", "persephone", "pan"])
        case .fearless:
            return byIds(["zeus", "ares", "artemis", "poseidon", "nike", "hades"])
        case .cunning:
            return byIds(["hermes", "athena", "hades", "pan", "apollo", "persephone"])
        case .righteous:
            return byIds(["zeus", "hera", "athena", "demeter", "hestia", "nike"])
        case .visionary:
            return byIds(["apollo", "helios", "selene", "persephone", "dionysus", "hephaestus"])
        }
    }

    private static func byIds(_ ids: [String]) -> [GodProfile] {
        let map = Dictionary(uniqueKeysWithValues: allGods.map { ($0.id, $0) })
        return ids.compactMap { map[$0] }
    }

    private static func daySeed(from date: Date) -> Int {
        let calendar = Calendar.current
        return calendar.ordinality(of: .day, in: .year, for: date) ?? 1
    }
}
