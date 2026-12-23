public import Byte
public import IETF_RFC_7519
internal import IETF_RFC_8259
internal import Time
public import Upstash

extension Upstash.QStash.Signature {
    public static let validity: Swift.Int64 = 300

    public static func claims(
        destination: Swift.String,
        body: [Byte],
        moment: Swift.Int64,
        id: Swift.String
    ) throws(IETF.RFC.`7519`.JWT.Claims.Error) -> IETF.RFC.`7519`.JWT.Claims {
        let issued = Time.Instant(secondsSinceUnixEpoch: moment)
        return try IETF.RFC.`7519`.JWT.Claims(
            issuer: "Upstash",
            subject: destination,
            expiration: Time.Instant(secondsSinceUnixEpoch: moment + Self.validity),
            notBefore: issued,
            issued: issued,
            identifier: id,
            extensions: ["body": .string(Self.digest(of: body))]
        )
    }
}
