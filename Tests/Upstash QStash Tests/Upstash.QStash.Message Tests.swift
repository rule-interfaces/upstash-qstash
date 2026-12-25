import Byte
import JSON
import Testing
import Time
import Upstash
import Upstash_QStash

@Suite
struct `Upstash.QStash.Message Tests` {

    static func message(body: [Byte]) throws -> Upstash.QStash.Message {
        Upstash.QStash.Message(
            id: "msg_1",
            destination: "https://example.com/hook",
            method: "POST",
            header: ["X-Customer": ["c1", "c2"]],
            body: body,
            maxRetries: 3,
            notBefore: Time.Instant(secondsSinceUnixEpoch: 1_800_000_000),
            createdAt: try Time.Instant(secondsSinceUnixEpoch: 1_799_999_999, nanosecondFraction: 500_000_000)
        )
    }

    static func written(_ message: Upstash.QStash.Message) throws -> String {
        var buffer: [UInt8] = []
        try Upstash.QStash.Message.coder.serialize(message, into: &buffer)
        return String(decoding: buffer, as: UTF8.self)
    }

    static let start = #"{"messageId":"msg_1","url":"https://example.com/hook","method":"POST","header":{"X-Customer":["c1","c2"]},"#
    static let end = #","maxRetries":3,"notBefore":1800000000000,"createdAt":1799999999500}"#

    @Test
    func `a body that is UTF-8 is written as text, and moments as milliseconds`() throws {
        let message = try Self.message(body: Array("{}".utf8).map { Byte(bitPattern: $0) })
        let text = Self.start + #""body":"{}""# + Self.end
        #expect(try Self.written(message) == text)
        #expect(try Upstash.QStash.Message.coder.parse(text) == message)
    }

    @Test
    func `a body that is no UTF-8 is written as base64`() throws {
        let message = try Self.message(body: [0xFF, 0x00, 0xFE].map { Byte(bitPattern: $0) })
        let text = Self.start + #""bodyBase64":"/wD+""# + Self.end
        #expect(try Self.written(message) == text)
        #expect(try Upstash.QStash.Message.coder.parse(text) == message)
    }
}
