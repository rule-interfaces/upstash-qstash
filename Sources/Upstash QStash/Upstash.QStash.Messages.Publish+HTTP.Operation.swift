import Cardinal
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Upstash

extension Upstash.QStash.Messages.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/publish"
        HTTP.Target.Rest<Upstash.QStash.Destination>()
        HTTP.Header.Field<HTTP.Router.Request, IETF.RFC.`9110`.Method>.Optional(Upstash.QStash.Header.method)
        HTTP.Header.Field<HTTP.Router.Request, Cardinal>.Optional(Upstash.QStash.Header.retries)
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Delay>.Optional(Upstash.QStash.Header.delay)
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Moment>.Optional(Upstash.QStash.Header.notBefore)
        Upstash.QStash.Content()
        HTTP.Header.Fields(prefixed: Upstash.QStash.Header.forwarding)
        HTTP.Header.Fields(prefixed: Upstash.QStash.Header.prefix)
        HTTP.Body.Bytes()
    }
}
