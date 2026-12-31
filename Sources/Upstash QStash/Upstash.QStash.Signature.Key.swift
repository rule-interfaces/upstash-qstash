public import JSON
public import Upstash

extension Upstash.QStash.Signature {
    @frozen public struct Key: RawRepresentable, Hashable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Upstash.QStash.Signature.Key: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension Upstash.QStash.Signature.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Upstash.QStash.Signature.Key: JSON.Coded {}
