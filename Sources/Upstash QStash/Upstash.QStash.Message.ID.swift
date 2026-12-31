public import JSON
public import Upstash

extension Upstash.QStash.Message {
    @frozen public struct ID: RawRepresentable, Hashable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Upstash.QStash.Message.ID: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension Upstash.QStash.Message.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Upstash.QStash.Message.ID: JSON.Coded {}
