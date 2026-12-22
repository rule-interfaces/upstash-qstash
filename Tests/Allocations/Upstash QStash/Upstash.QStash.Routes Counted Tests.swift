#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        @Test
        func `Keys.Get.route builds its route`() {
            // CEILING: the route holds one allocation, and one for its literal path.
            Self.record("Upstash.QStash.Keys.Get.route", expected: 2) { Benchmark.consume(Upstash.QStash.Keys.Get.route) }
        }

        @Test
        func `Messages.Cancel.route builds its route`() {
            // CEILING: the route holds one allocation, and one for its literal path.
            Self.record("Upstash.QStash.Messages.Cancel.route", expected: 2) { Benchmark.consume(Upstash.QStash.Messages.Cancel.route) }
        }

        @Test
        func `Messages.Get.route builds its route`() {
            // CEILING: the route holds one allocation, and one for its literal path.
            Self.record("Upstash.QStash.Messages.Get.route", expected: 2) { Benchmark.consume(Upstash.QStash.Messages.Get.route) }
        }

        @Test
        func `Messages.Publish.route builds its route`() {
            // CEILING: the route holds one allocation, and one for its literal path.
            Self.record("Upstash.QStash.Messages.Publish.route", expected: 2) { Benchmark.consume(Upstash.QStash.Messages.Publish.route) }
        }
    }
#endif
