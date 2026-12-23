import Byte
import IETF_RFC_7519
import IETF_RFC_8259
import Testing
import Time
import Upstash
import Upstash_QStash

@Suite
struct `Upstash.QStash.Signature Tests` {

    static func bytes(_ text: String) -> [Byte] { Array(text.utf8).map { Byte(bitPattern: $0) } }

    static func claims() throws -> IETF.RFC.`7519`.JWT.Claims {
        try Upstash.QStash.Signature.claims(
            destination: "https://example.com/hook?a=b",
            body: bytes(#"{"hello":"world"}"#),
            moment: 1_800_000_000,
            id: "msg_1.1"
        )
    }

    @Test
    func `the claims are Upstash.QStash's: issuer, the destination, five minutes, the body's digest`() throws {
        let claims = try Self.claims()
        #expect(claims.issuer == "Upstash")
        #expect(claims.subject == "https://example.com/hook?a=b")
        #expect(claims.notBefore == Time.Instant(secondsSinceUnixEpoch: 1_800_000_000))
        #expect(claims.expiration == Time.Instant(secondsSinceUnixEpoch: 1_800_000_300))
        #expect(claims.extensions["body"] == .string("k6I5cakU5erL8KjSUVTNownDwccvu5kU1Hxg88toFYg"))
    }

    @Test
    func `a token is the one openssl gives for the same input and key`() throws {
        #expect(
            try Upstash.QStash.Signature(Self.claims(), key: "sig_current")?.token
                == "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJVcHN0YXNoIiwic3ViIjoiaHR0cHM6Ly9leGFtcGxlLmNvbS9ob29rP2E9YiIsImV4cCI6MTgwMDAwMDMwMCwibmJmIjoxODAwMDAwMDAwLCJpYXQiOjE4MDAwMDAwMDAsImp0aSI6Im1zZ18xLjEiLCJib2R5IjoiazZJNWNha1U1ZXJMOEtqU1VWVE5vd25Ed2NjdnU1a1UxSHhnODh0b0ZZZyJ9._QUIkqDuf-znwOhDjSsP2qIImryW6Vi6jfoMAmXWfc8"
        )
    }

    @Test
    func `another key gives another token`() throws {
        let claims = try Self.claims()
        #expect(Upstash.QStash.Signature(claims, key: "sig_current") != Upstash.QStash.Signature(claims, key: "sig_next"))
    }
}
