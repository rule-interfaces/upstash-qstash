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

    static let current: Upstash.QStash.Signature.Key = "sig_current_key_of_32_characters"

    static let next: Upstash.QStash.Signature.Key = "sig_next_key_made_32_characters_"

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
            try Upstash.QStash.Signature(Self.claims(), key: Self.current)?.token
                == "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJVcHN0YXNoIiwic3ViIjoiaHR0cHM6Ly9leGFtcGxlLmNvbS9ob29rP2E9YiIsImV4cCI6MTgwMDAwMDMwMCwibmJmIjoxODAwMDAwMDAwLCJpYXQiOjE4MDAwMDAwMDAsImp0aSI6Im1zZ18xLjEiLCJib2R5IjoiazZJNWNha1U1ZXJMOEtqU1VWVE5vd25Ed2NjdnU1a1UxSHhnODh0b0ZZZyJ9.QjrdXv9feByIDfPII0mQtVi6klLl-30xirnEFw2D3nA"
        )
    }

    @Test
    func `another key gives another token`() throws {
        let claims = try Self.claims()
        #expect(Upstash.QStash.Signature(claims, key: Self.current) != Upstash.QStash.Signature(claims, key: Self.next))
    }

    @Test
    func `a key under the 32 bytes that HS256 asks gives no token`() throws {
        #expect(try Upstash.QStash.Signature(Self.claims(), key: "sig_current_key_of_31_character") == nil)
    }
}
