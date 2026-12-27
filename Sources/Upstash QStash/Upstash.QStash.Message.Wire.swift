import Byte
import Cardinal
import Coder_Macros
import IETF_RFC_4648
import JSON
import JSON_IETF_RFC_4648
import JSON_Macros
import Time
import Upstash

extension Upstash.QStash.Message {
    @Coded(nulls: .omitted)
    struct Wire {
        @Named("messageId") var id: Upstash.QStash.Message.ID
        @Named("url") var destination: Upstash.QStash.Destination
        var method: Swift.String
        @Absent([:]) var header: [Swift.String: [Swift.String]]
        var body: Swift.String?
        @Named("bodyBase64") var base64: IETF.RFC.`4648`.Base64.Bytes?
        var maxRetries: Cardinal
        var notBefore: Swift.Int64
        var createdAt: Swift.Int64
    }
}

extension Upstash.QStash.Message.Wire {
    init(_ message: borrowing Upstash.QStash.Message) throws(JSON.Error) {
        let text = Swift.String(validating: message.body.map(\.bitPattern), as: Swift.UTF8.self)
        self.init(
            id: message.id,
            destination: message.destination,
            method: message.method,
            header: message.header,
            body: text,
            base64: text == nil ? IETF.RFC.`4648`.Base64.Bytes(bytes: message.body) : nil,
            maxRetries: message.maxRetries,
            notBefore: try Self.milliseconds(message.notBefore),
            createdAt: try Self.milliseconds(message.createdAt)
        )
    }

    static func milliseconds(_ instant: Time.Instant) throws(JSON.Error) -> Swift.Int64 {
        do throws(Time.Instant.Error) {
            return try Time.Instant.Offset<Time.Epoch.Unix, Time.Millisecond>(instant).value
        } catch {
            throw .typeMismatch(expected: "a moment in milliseconds of 64 bits", got: "\(instant.seconds) seconds")
        }
    }

    static func instant(milliseconds: Swift.Int64) throws(JSON.Error) -> Time.Instant {
        do throws(Time.Instant.Error) {
            return try Time.Instant.Offset<Time.Epoch.Unix, Time.Millisecond>(milliseconds).instant
        } catch {
            throw .typeMismatch(expected: "milliseconds of a moment", got: "\(milliseconds)")
        }
    }
}

extension Upstash.QStash.Message {
    init(_ wire: Upstash.QStash.Message.Wire) throws(JSON.Error) {
        self.init(
            id: wire.id,
            destination: wire.destination,
            method: wire.method,
            header: wire.header,
            body: wire.body.map { $0.utf8.map { Byte(bitPattern: $0) } } ?? wire.base64?.bytes ?? [],
            maxRetries: wire.maxRetries,
            notBefore: try Upstash.QStash.Message.Wire.instant(milliseconds: wire.notBefore),
            createdAt: try Upstash.QStash.Message.Wire.instant(milliseconds: wire.createdAt)
        )
    }
}
