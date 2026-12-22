public import Time
public import Upstash

extension Upstash.QStash {
    @frozen public struct Moment: Hashable, Sendable {
        public let instant: Time.Instant

        public init?(_ instant: Time.Instant) {
            guard instant.seconds >= 0, instant.nanoseconds == 0 else { return nil }
            self.instant = instant
        }
    }
}

extension Upstash.QStash.Moment: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        guard let seconds = Swift.Int64(description) else { return nil }
        self.init(Time.Instant(secondsSinceUnixEpoch: seconds))
    }

    public var description: Swift.String { Swift.String(instant.seconds) }
}
