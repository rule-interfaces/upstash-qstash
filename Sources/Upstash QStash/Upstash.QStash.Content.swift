public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import Parser
import Serializer
public import Upstash

extension Upstash.QStash {
    @frozen public struct Content {
        public init() {}
    }
}

extension Upstash.QStash.Content: Parsing, Serializing, Coding {
    public typealias Input = HTTP.Router.Request
    public typealias Output = IETF.RFC.`9110`.MediaType?
    public typealias Buffer = HTTP.Router.Request
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public borrowing func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> IETF.RFC.`9110`.MediaType? {
        guard let field = input.headers.first(where: { $0.name == .contentType })?.value else { return nil }
        let type: IETF.RFC.`9110`.MediaType
        do throws(IETF.RFC.`9110`.MediaType.Error) {
            type = try IETF.RFC.`9110`.MediaType(field.text)
        } catch {
            throw .mismatch
        }
        input.headers.remove(.contentType)
        return type
    }

    public func serialize(_ output: IETF.RFC.`9110`.MediaType?, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        guard let output else { return }
        let field: HTTP.Field
        do throws(HTTP.Field.Error) {
            field = try HTTP.Field(contentType: output)
        } catch {
            throw .unprintable
        }
        buffer.headers.remove(.contentType)
        buffer.headers.append(field)
    }
}

extension Upstash.QStash.Content: Swift.Equatable {}
extension Upstash.QStash.Content: Swift.Hashable {}
