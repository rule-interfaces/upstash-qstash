public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import Upstash

extension Upstash.QStash.Failure: HTTP.Failure {
    public static var refusal: HTTP.Reply.Stated<Upstash.QStash.Error.Codec, Upstash.QStash.Failure> {
        .init(
            Upstash.QStash.Error.coder,
            reading: { stated, status in .refused(stated, status) },
            writing: { (failure: Upstash.QStash.Failure) throws(HTTP.Router.Error) in
                guard case .refused(let error, let status) = failure else { throw .unprintable }
                return (status, error)
            }
        )
    }

    public static func unreachable(_ error: any Swift.Error) -> Self { .unreachable }

    public static func unreadable(_ error: HTTP.Router.Error) -> Self { .unreadable }
}
