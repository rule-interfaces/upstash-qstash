public import Byte
import IETF_RFC_4648
import IETF_RFC_7515
import IETF_RFC_7518
public import IETF_RFC_7519
import NIST_FIPS_180
public import Upstash

extension Upstash.QStash {
    @frozen public struct Signature: Hashable, Sendable {
        public let token: Swift.String

        public init?(_ claims: IETF.RFC.`7519`.JWT.Claims, key: Upstash.QStash.Signature.Key) {
            guard let header = Self.header else { return nil }
            do throws(IETF.RFC.`7518`.Error) {
                let signer = try IETF.RFC.`7518`.Signer(.hs256, secret: key.description.utf8.map(Byte.init(bitPattern:)))
                self.token = try IETF.RFC.`7515`.JWS(header: header, payload: claims.bytes).signed(by: signer).description
            } catch {
                return nil
            }
        }
    }
}

extension Upstash.QStash.Signature {
    private static let header: IETF.RFC.`7515`.Header? = {
        do throws(IETF.RFC.`7515`.Error) {
            return try IETF.RFC.`7515`.Header(algorithm: IETF.RFC.`7518`.Algorithm.hs256.description, type: "JWT")
        } catch {
            return nil
        }
    }()

    public static func digest(of bytes: [Byte]) -> Swift.String {
        NIST.FIPS.`180`.SHA256.digest(bytes).span.base64.url.encoded(padding: .omitted)
    }
}
