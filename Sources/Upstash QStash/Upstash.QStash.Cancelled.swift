public import Cardinal
public import JSON
public import JSON_Macros
public import Upstash

extension Upstash.QStash {
    @Coded
    @frozen public struct Cancelled: JSON.Coded, Hashable {
        public var cancelled: Cardinal

        public init(cancelled: Cardinal = 1) {
            self.cancelled = cancelled
        }
    }
}
