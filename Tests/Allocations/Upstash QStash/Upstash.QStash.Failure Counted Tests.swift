#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        static let refused: HTTP.Router.Response = {
            var response = HTTP.Router.Response(status: .notFound)
            response.content = #"{"error":"message not found"}"#.utf8.map(Byte.init(bitPattern:))
            return response
        }()

        static let refusal = Upstash.QStash.Failure.refused(Upstash.QStash.Error(error: "message not found"), .notFound)

        @Test
        func `Failure.unreachable(_:) drops the error`() {
            Self.record("Upstash.QStash.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Upstash.QStash.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
        }

        @Test
        func `Failure.Refusal.parse(_:) reads the error of a refused call`() {
            // CEILING: the error holds its text.
            Self.record("Upstash.QStash.Failure.Refusal.parse(_:)", expected: 1) {
                var response = Self.refused
                do throws(HTTP.Router.Error) { Benchmark.consume(try Upstash.QStash.Failure.refusal.parse(&response)) } catch {}
            }
        }

        @Test
        func `Failure.Refusal.serialize(_:into:) writes the error of a refused call`() {
            // CEILING: the error is written as text, copied to bytes, and the content type is added to the response's header fields.
            Self.record("Upstash.QStash.Failure.Refusal.serialize(_:into:)", expected: 6) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try Upstash.QStash.Failure.refusal.serialize(Self.refusal, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
