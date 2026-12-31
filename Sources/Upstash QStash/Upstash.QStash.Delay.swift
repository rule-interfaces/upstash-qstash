public import Cardinal
public import Upstash

extension Upstash.QStash {
    @frozen public struct Delay: Hashable {
        public let seconds: Cardinal

        public init(seconds: Cardinal) {
            self.seconds = seconds
        }
    }
}

extension Upstash.QStash.Delay: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        var seconds = 0
        var digits = ""
        var parts = 0
        for character in description {
            if character.isASCII, character.isNumber {
                digits.append(character)
                continue
            }
            let unit: Swift.Int
            switch character {
            case "s": unit = 1
            case "m": unit = 60
            case "h": unit = 3600
            case "d": unit = 86400
            default: return nil
            }
            guard let number = Swift.Int(digits) else { return nil }
            let (product, overflowed) = number.multipliedReportingOverflow(by: unit)
            let (sum, overflowedSum) = seconds.addingReportingOverflow(product)
            guard !overflowed, !overflowedSum else { return nil }
            seconds = sum
            digits = ""
            parts += 1
        }
        guard digits.isEmpty, parts > 0 else { return nil }
        self.init(seconds: Cardinal(Swift.UInt(seconds)))
    }

    public var description: Swift.String { "\(seconds)s" }
}
