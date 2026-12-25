public import Byte
public import Cardinal
import Product_Macro
public import Time
public import Upstash

extension Upstash.QStash {
    @Memberwise
    @frozen public struct Message: Hashable, Sendable {
        public var id: Upstash.QStash.Message.ID
        public var destination: Upstash.QStash.Destination
        public var method: Swift.String
        public var header: [Swift.String: [Swift.String]] = [:]
        public var body: [Byte]
        public var maxRetries: Cardinal
        public var notBefore: Time.Instant
        public var createdAt: Time.Instant
    }
}
