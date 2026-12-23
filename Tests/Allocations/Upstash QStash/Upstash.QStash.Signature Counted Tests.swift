#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        static let posted: [Byte] = #"{"hello":"world"}"#.utf8.map(Byte.init(bitPattern:))

        static let claims = Upstash.QStash.Signature.Claims(
            destination: "https://example.com/hook",
            body: posted,
            moment: 1_800_000_000,
            id: "msg_1"
        )

        @Test
        func `Signature.digest(of:) allocates its text`() {
            Self.record("Upstash.QStash.Signature.digest(of:)", expected: 1) { Benchmark.consume(Upstash.QStash.Signature.digest(of: Self.posted)) }
        }

        @Test
        func `Signature.Claims.init(destination:body:moment:id:) allocates the digest it holds`() {
            Self.record("Upstash.QStash.Signature.Claims.init(destination:body:moment:id:)", expected: 1) {
                Benchmark.consume(
                    Upstash.QStash.Signature.Claims(destination: "https://example.com/hook", body: Self.posted, moment: 1_800_000_000, id: "msg_1")
                )
            }
        }

        @Test
        func `Signature.init(_:key:) signs the claims`() {
            // CEILING: the token is one string; the rest is the claims as JSON and as bytes, ietf-rfc-7519's read header, encoded parts and signing input,
            // and the arrays that ietf-rfc-2104's HMAC takes, pads and returns.
            Self.record("Upstash.QStash.Signature.init(_:key:)", expected: 15) {
                Benchmark.consume(Upstash.QStash.Signature(Self.claims, key: "sig_current"))
            }
        }
    }
#endif
