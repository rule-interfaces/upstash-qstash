public import JSON
public import Upstash

extension Upstash.QStash.Message {
    @frozen public struct Coder {
        public init() {}
    }
}

extension Upstash.QStash.Message.Coder: JSON.Coding {
    public var shape: JSON.Shape { Upstash.QStash.Message.Wire.coder.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Upstash.QStash.Message {
        try Upstash.QStash.Message(Upstash.QStash.Message.Wire.coder.parse(&input))
    }

    public func serialize(_ output: borrowing Upstash.QStash.Message, into buffer: inout [Swift.UInt8]) throws(JSON.Error) {
        try Upstash.QStash.Message.Wire.coder.serialize(Upstash.QStash.Message.Wire(output), into: &buffer)
    }

    public func json(_ output: borrowing Upstash.QStash.Message) throws(JSON.Error) -> JSON {
        try Upstash.QStash.Message.Wire.coder.json(Upstash.QStash.Message.Wire(output))
    }
}

extension Upstash.QStash.Message: JSON.Coded {
    public static var coder: Upstash.QStash.Message.Coder { Upstash.QStash.Message.Coder() }
}

extension Upstash.QStash.Message.Coder: Swift.Equatable {}
extension Upstash.QStash.Message.Coder: Swift.Hashable {}
