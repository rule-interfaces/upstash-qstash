public import Byte
public import Cardinal
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_9110
public import Interface
public import Upstash

extension Upstash.QStash {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func publish(
                destination: Upstash.QStash.Destination,
                method: IETF.RFC.`9110`.Method?,
                retries: Cardinal?,
                delay: Upstash.QStash.Delay?,
                notBefore: Upstash.QStash.Moment?,
                type: IETF.RFC.`9110`.MediaType?,
                forward: [HTTP.Field],
                options: [HTTP.Field],
                body: [Byte]
            ) async throws(Upstash.QStash.Failure) -> Upstash.QStash.Published

            func get(id: Upstash.QStash.Message.ID) async throws(Upstash.QStash.Failure) -> Upstash.QStash.Message

            func cancel(id: Upstash.QStash.Message.ID) async throws(Upstash.QStash.Failure) -> Upstash.QStash.Cancelled
        }
    }
}

extension Upstash.QStash.Messages: HTTP.Interface {}
