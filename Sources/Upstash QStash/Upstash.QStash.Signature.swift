import ASCII
public import Byte
import IETF_RFC_2104
import IETF_RFC_4648
public import IETF_RFC_7519
import NIST_FIPS_180_4
public import Upstash

extension Upstash.QStash {
    @frozen public struct Signature: Hashable, Sendable {
        public let token: Swift.String

        public init?(_ claims: IETF.RFC.`7519`.JWT.Claims, key: Upstash.QStash.Signature.Key) {
            let input: [Byte]
            do throws(IETF.RFC.`7519`.JWT.Error) {
                input = try IETF.RFC.`7519`.JWT(header: Self.header, payload: claims.bytes, signature: []).signingInput
            } catch {
                return nil
            }
            var token: [UInt8] = []
            token.reserveCapacity(input.count + 1 + Self.encodedDigestLength)
            token.append(contentsOf: input.lazy.map(\.underlying))
            let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: token, key: Array(key.description.utf8))
            token.append(ASCII.Code.period.underlying)
            token.append(contentsOf: IETF.RFC.`4648`.Base64.URL.encode(code.lazy.map(Byte.init(bitPattern:))).lazy.map(\.underlying))
            self.token = Swift.String(decoding: token, as: UTF8.self)
        }
    }
}

extension Upstash.QStash.Signature {
    private static let header: [Byte] = #"{"alg":"HS256","typ":"JWT"}"#.utf8.map(Byte.init(bitPattern:))

    private static let encodedDigestLength = 43

    public static func digest(of bytes: [Byte]) -> Swift.String {
        NIST.FIPS.`180-4`.SHA256.digest(bytes).span.base64.url.encoded()
    }
}
