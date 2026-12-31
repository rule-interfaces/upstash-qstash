public import JSON
public import JSON_Macros
public import Upstash

extension Upstash.QStash {
    @Coded(nulls: .omitted)
    @frozen public struct Published: JSON.Coded, Hashable {
        public var messageId: Upstash.QStash.Message.ID
        public var deduplicated: Swift.Bool?

        public init(messageId: Upstash.QStash.Message.ID, deduplicated: Swift.Bool? = nil) {
            self.messageId = messageId
            self.deduplicated = deduplicated
        }
    }
}
