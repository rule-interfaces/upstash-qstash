public import Cardinal
import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro
public import Upstash

extension Upstash.QStash {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Message: JSON.Coded, Hashable, Sendable {
        @Named("messageId") public var id: Upstash.QStash.Message.ID
        @Named("url") public var destination: Upstash.QStash.Destination
        public var method: Swift.String
        public var header: [Swift.String: [Swift.String]] = [:]
        public var body: Swift.String?
        @Named("bodyBase64") public var base64: Swift.String? = nil
        public var maxRetries: Cardinal
        public var notBefore: Swift.Int64
        public var createdAt: Swift.Int64
    }
}
