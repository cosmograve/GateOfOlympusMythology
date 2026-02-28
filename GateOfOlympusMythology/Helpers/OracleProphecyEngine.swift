import Foundation

enum OracleProphecyEngine {
    private static let shortStarts = [
        "A new path opens soon.",
        "A hidden answer is near.",
        "Fortune turns in your favor.",
        "A delayed wish begins to move.",
        "Your next step brings clarity."
    ]

    private static let shortEnds = [
        "Trust your first instinct.",
        "Choose action over doubt.",
        "Protect your energy.",
        "Wait for the right moment.",
        "Silence will guide you."
    ]

    private static let openings = [
        "The threads of fate tighten:",
        "The temple echoes with one answer:",
        "A sign appears in the night sky:",
        "From the bronze gates comes a whisper:",
        "The laurel crown turns toward you:"
    ]

    private static let paths = [
        "your next step must be taken with courage",
        "a delayed path will soon open",
        "a trusted ally will reveal hidden truth",
        "what seems lost is moving back to you",
        "your patience is about to be rewarded",
        "an old promise will return with new meaning",
        "a difficult choice will become clear at dawn",
        "silence will protect you better than argument"
    ]

    private static let omens = [
        "after the third sign",
        "when water and fire meet",
        "before the next moon is full",
        "once you release what no longer serves you",
        "when you stop asking for permission",
        "as soon as you trust your first instinct",
        "after an unexpected message arrives",
        "when you choose action over hesitation"
    ]

    private static let guidance = [
        "Keep your word.",
        "Do not chase every voice.",
        "Leave room for surprise.",
        "Protect your energy.",
        "Share less, build more.",
        "Move quietly and consistently.",
        "Choose clarity over speed.",
        "Honor your own timing."
    ]

    static func generate(for question: String) -> String {
        let seed = stableSeed(from: question)

        let opening = pick(from: openings, seed: seed, offset: 3)
        let path = pick(from: paths, seed: seed, offset: 11)
        let omen = pick(from: omens, seed: seed, offset: 29)
        let advice = pick(from: guidance, seed: seed, offset: 47)

        return "\(opening) \(path) \(omen). \(advice)"
    }

    static func generateRandom(for question: String) -> String {
        let start = shortStarts.randomElement() ?? shortStarts[0]
        let end = shortEnds.randomElement() ?? shortEnds[0]
        return "\(start) \(end)"
    }

    private static func pick(from source: [String], seed: Int, offset: Int) -> String {
        guard !source.isEmpty else { return "" }
        let index = abs(seed &+ offset) % source.count
        return source[index]
    }

    private static func stableSeed(from text: String) -> Int {
        let normalized = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return normalized.unicodeScalars.reduce(17) { partial, scalar in
            (partial &* 31) &+ Int(scalar.value)
        }
    }
}
