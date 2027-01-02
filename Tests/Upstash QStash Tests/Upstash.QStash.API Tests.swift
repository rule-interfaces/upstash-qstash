import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IANA_Media_Types
import IETF_RFC_9110
import Interface
import JSON
import Standard_Library_Extensions_Test_Support
import Testing
import Time
import Upstash
import Upstash_QStash
import Upstash_QStash_Test_Support

@Suite
struct `Upstash.QStash.API Tests` {

    static func bytes(_ text: String) -> [Byte] { [Byte](utf8: text) }

    static func field(_ name: String, _ value: String) -> HTTP.Field {
        HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value))
    }

    static func published() throws -> HTTP.Router.Request {
        var request = HTTP.Router.Request(
            method: .post,
            target: try HTTP.Target("/v2/publish/https://example.com/hook?a=b"),
            content: bytes(#"{"hello":"world"}"#)
        )
        request.headers.append(field("Authorization", "Bearer token"))
        request.headers.append(field("Content-Type", "application/json"))
        request.headers.append(field("Upstash-Method", "POST"))
        request.headers.append(field("Upstash-Retries", "2"))
        request.headers.append(field("Upstash-Delay", "1h30m"))
        request.headers.append(field("Upstash-Forward-X-Customer", "c1"))
        request.headers.append(field("Upstash-Telemetry-Sdk", "upstash-qstash-js@2"))
        request.headers.append(field("Upstash-Callback", "https://example.com/done"))
        return request
    }

    static let call = Upstash.QStash.API.Call.messages(
        .publish(
            destination: "https://example.com/hook?a=b",
            method: .post,
            retries: 2,
            delay: Upstash.QStash.Delay(seconds: 5400),
            notBefore: nil,
            type: .json,
            forward: [field("X-Customer", "c1")],
            options: [field("Telemetry-Sdk", "upstash-qstash-js@2"), field("Callback", "https://example.com/done")],
            body: bytes(#"{"hello":"world"}"#)
        )
    )

    @Test
    func `the API and each of its parts read back the calls they print`() throws {
        #expect(try Upstash.QStash.API.Laws.reads(Self.call))
        #expect(try Upstash.QStash.Messages.Laws.reads(.get(id: "msg_1")))
        #expect(try Upstash.QStash.Keys.Laws.reads(.get()))
    }

    @Test
    func `a publish as the SDK prints it is read as one call`() throws {
        #expect(try Upstash.QStash.API.router.call(for: Self.published()) == Self.call)
    }

    @Test
    func `a call is printed and read back as the same call`() throws {
        #expect(try HTTP.Law.reads(Self.call, with: Upstash.QStash.API.router))
        #expect(try HTTP.Law.reads(Upstash.QStash.API.Call.messages(.get(id: "msg_1")), with: Upstash.QStash.API.router))
        #expect(try HTTP.Law.reads(Upstash.QStash.API.Call.messages(.cancel(id: "msg_1")), with: Upstash.QStash.API.router))
        let request = try Upstash.QStash.API.router.request(for: Self.call)
        #expect(request.target.reference == "/v2/publish/https://example.com/hook?a=b")
        #expect(try Upstash.QStash.API.router.request(for: .messages(.cancel(id: "msg_1"))).method == .delete)
    }

    @Test
    func `a delay is a sum of parts, and a part without a unit is none`() {
        #expect(Upstash.QStash.Delay("50s")?.seconds == 50)
        #expect(Upstash.QStash.Delay("1d10h30m")?.seconds == 124_200)
        #expect(Upstash.QStash.Delay("10") == nil)
        #expect(Upstash.QStash.Delay("") == nil)
        #expect(Upstash.QStash.Delay("5x") == nil)
    }

    @Test
    func `a moment is whole seconds from the Unix epoch on, and prints as it is read`() throws {
        let moment = try #require(Upstash.QStash.Moment("1800000000"))
        #expect(moment.instant == Time.Instant(secondsSinceUnixEpoch: 1_800_000_000))
        #expect(moment.description == "1800000000")
        #expect(Upstash.QStash.Moment("-1") == nil)
        #expect(Upstash.QStash.Moment("soon") == nil)
        #expect(try Upstash.QStash.Moment(Time.Instant(secondsSinceUnixEpoch: 1, nanosecondFraction: 1)) == nil)
    }

    @Test
    func `retries and a moment are printed as numbers`() throws {
        let call = Upstash.QStash.API.Call.messages(
            .publish(
                destination: "https://example.com/hook",
                method: nil,
                retries: 2,
                delay: nil,
                notBefore: Upstash.QStash.Moment("1800000000"),
                type: nil,
                forward: [],
                options: [],
                body: []
            )
        )
        let request = try Upstash.QStash.API.router.request(for: call)
        #expect(request.headers[Upstash.QStash.Header.retries].map(\.description) == ["2"])
        #expect(request.headers[Upstash.QStash.Header.notBefore].map(\.description) == ["1800000000"])
        #expect(try HTTP.Law.reads(call, with: Upstash.QStash.API.router))
    }

    @Test(.hang)
    func `a client over an answer gets what the implementation gives, a refusal with its status included`() async throws {
        let implementation = Upstash.QStash.API(
            messages: Upstash.QStash.Messages(
                publish: { _ throws(Upstash.QStash.Failure) in Upstash.QStash.Published(messageId: "msg_1") },
                get: { input throws(Upstash.QStash.Failure) in
                    guard input.id == "msg_1" else { throw .refused(Upstash.QStash.Error(error: "message not found"), .notFound) }
                    return Upstash.QStash.Message(
                        id: "msg_1",
                        destination: "https://example.com/hook",
                        method: "POST",
                        header: ["X-Customer": ["c1"]],
                        body: Self.bytes("{}"),
                        maxRetries: 3,
                        notBefore: Time.Instant(secondsSinceUnixEpoch: 1),
                        createdAt: Time.Instant(secondsSinceUnixEpoch: 1)
                    )
                },
                cancel: { _ throws(Upstash.QStash.Failure) in Upstash.QStash.Cancelled() }
            ),
            keys: Upstash.QStash.Keys(get: { _ throws(Upstash.QStash.Failure) in Upstash.QStash.Signature.Keys(current: "sig_a", next: "sig_b") })
        )
        let client = Upstash.QStash.API(sending: Upstash.QStash.API.served(implementation))
        #expect(try await client.messages.get(id: "msg_1").header == ["X-Customer": ["c1"]])
        #expect(try await client.messages.cancel(id: "msg_1") == Upstash.QStash.Cancelled(cancelled: 1))
        await #expect(throws: Upstash.QStash.Failure.refused(Upstash.QStash.Error(error: "message not found"), .notFound)) {
            try await client.messages.get(id: "msg_2")
        }
        #expect(try await client.keys.get() == Upstash.QStash.Signature.Keys(current: "sig_a", next: "sig_b"))
        #expect(try Upstash.QStash.API.router.request(for: .keys(.get())).target.reference == "/v2/keys")
        let response = await Upstash.QStash.API.served(implementation)(try Self.published())
        #expect(response.status == .ok)
        #expect(response.content == Self.bytes(#"{"messageId":"msg_1"}"#))
        let got = await Upstash.QStash.API.served(implementation)(try Upstash.QStash.API.router.request(for: .messages(.get(id: "msg_1"))))
        let text = String(decoding: got.content ?? [], as: UTF8.self)
        #expect(text.contains(#""messageId":"msg_1""#))
        #expect(text.contains(#""url":"https://example.com/hook""#))
        #expect(text.contains(#""maxRetries":3"#))
    }

    struct Offline: Swift.Error {}

    @Test(.hang)
    func `a client that gets no answer is unreachable, and one that gets no keys cannot read it`() async throws {
        let offline = Upstash.QStash.API(sending: { _ in throw Offline() })
        await #expect(throws: Upstash.QStash.Failure.unreachable) { try await offline.keys.get() }
        let garbled = Upstash.QStash.API(sending: { _ in HTTP.Router.Response(status: .ok, content: Self.bytes("{")) })
        await #expect(throws: Upstash.QStash.Failure.unreadable) { try await garbled.keys.get() }
    }

    @Test
    func `a signing key from text is the key written as a literal`() {
        let text = "sig_a"
        #expect(Upstash.QStash.Signature.Key(text) == "sig_a")
    }
}
