public import IETF_RFC_9110
public import Upstash

extension Upstash.QStash {
    @frozen public enum Failure: Swift.Error, Hashable {
        case refused(Upstash.QStash.Error?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
