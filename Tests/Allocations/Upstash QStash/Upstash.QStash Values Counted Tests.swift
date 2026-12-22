#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        static let api = Upstash.QStash.API(
            messages: Upstash.QStash.Messages(
                publish: { _ throws(Upstash.QStash.Failure) in throw .unreachable },
                get: { _ throws(Upstash.QStash.Failure) in throw .unreachable },
                cancel: { _ throws(Upstash.QStash.Failure) in throw .unreachable }
            ),
            keys: Upstash.QStash.Keys(get: { _ throws(Upstash.QStash.Failure) in throw .unreachable })
        )

        static let moment = Upstash.QStash.Moment(1_800_000_000)
        static let retries = Upstash.QStash.Retries(3)

        @Test
        func `API.served(_:) holds the API in its closure`() {
            // CEILING: the closure that is returned holds the API.
            Self.record("Upstash.QStash.API.served(_:)", expected: 2) { Benchmark.consume(Upstash.QStash.API.served(Self.api)) }
        }

        @Test
        func `Moment.description prints its seconds`() {
            Self.record("Upstash.QStash.Moment.description", expected: 1) { Benchmark.consume(Self.moment?.description) }
        }

        @Test
        func `Retries.description prints its count`() {
            Self.record("Upstash.QStash.Retries.description", expected: 1) { Benchmark.consume(Self.retries?.description) }
        }
    }
#endif
