public import JSON
public import JSON_Macros
public import Upstash

extension Upstash.QStash.Signature {
    @Coded(nulls: .omitted)
    @frozen public struct Keys: JSON.Coded, Hashable {
        public var current: Upstash.QStash.Signature.Key
        public var next: Upstash.QStash.Signature.Key

        public init(current: Upstash.QStash.Signature.Key, next: Upstash.QStash.Signature.Key) {
            self.current = current
            self.next = next
        }
    }
}
