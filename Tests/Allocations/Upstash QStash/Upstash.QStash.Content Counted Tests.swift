#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing
    import Upstash
    import Upstash_QStash

    extension Allocations {
        static let plain: HTTP.Router.Request = {
            var request = HTTP.Router.Request.blank
            request.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "text/plain")))
            return request
        }()

        static let type: IETF.RFC.`9110`.MediaType? = {
            var request = plain
            do throws(HTTP.Router.Error) { return try Upstash.QStash.Content().parse(&request) } catch { return nil }
        }()

        @Test
        func `Content.parse(_:) reads the media type`() {
            // CEILING: the media type holds its parts, and the request's header fields are copied before one is removed.
            Self.record("Upstash.QStash.Content.parse(_:)", expected: 3) {
                var request = Self.plain
                do throws(HTTP.Router.Error) { Benchmark.consume(try Upstash.QStash.Content().parse(&request)) } catch {}
                Benchmark.consume(request)
            }
        }

        @Test
        func `Content.serialize(_:into:) writes the media type`() {
            // CEILING: the request's header fields grow by one.
            Self.record("Upstash.QStash.Content.serialize(_:into:)", expected: 1) {
                var request = HTTP.Router.Request.blank
                do throws(HTTP.Router.Error) { try Upstash.QStash.Content().serialize(Self.type, into: &request) } catch {}
                Benchmark.consume(request)
            }
        }
    }
#endif
