public import JSON
public import JSON_Macros
public import Upstash

extension Upstash.QStash {
    @Coded
    @frozen public struct Error: JSON.Coded, Hashable {
        public var error: Swift.String

        public init(error: Swift.String) {
            self.error = error
        }
    }
}
