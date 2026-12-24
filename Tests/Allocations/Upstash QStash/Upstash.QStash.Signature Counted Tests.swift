#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_7519
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        static let posted: [Byte] = #"{"hello":"world"}"#.utf8.map(Byte.init(bitPattern:))

        static func claims() throws -> IETF.RFC.`7519`.JWT.Claims {
            try Upstash.QStash.Signature.claims(destination: "https://example.com/hook", body: posted, moment: 1_800_000_000, id: "msg_1")
        }

        @Test
        func `Signature.digest(of:) allocates its text`() {
            Self.record("Upstash.QStash.Signature.digest(of:)", expected: 1) { Benchmark.consume(Upstash.QStash.Signature.digest(of: Self.posted)) }
        }

        @Test
        func `Signature.claims(destination:body:moment:id:) allocates what the claims hold`() {
            // CEILING: the digest the claims hold, the array of the one claim beside the registered ones, and ietf-rfc-7519's set of its name.
            Self.record("Upstash.QStash.Signature.claims(destination:body:moment:id:)", expected: 3) {
                do {
                    Benchmark.consume(try Self.claims())
                } catch {
                    Issue.record("the claims are not made")
                }
            }
        }

        @Test
        func `Signature.init(_:key:) signs the claims`() throws {
            // CEILING: the token is one string; the rest is the claims as JSON and as bytes, ietf-rfc-7515's encoded parts and signing input,
            // and the arrays that ietf-rfc-7518's HMAC takes, pads and returns.
            let claims = try Self.claims()
            Self.record("Upstash.QStash.Signature.init(_:key:)", expected: 22) {
                Benchmark.consume(Upstash.QStash.Signature(claims, key: "sig_current_key_of_32_characters"))
            }
        }
    }
#endif
