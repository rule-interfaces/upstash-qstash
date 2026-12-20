public import HTTP
public import IETF_RFC_9110
public import Upstash

extension Upstash.QStash {
    @frozen public enum Header {}
}

extension Upstash.QStash.Header {
    public static let prefix = "Upstash-"

    public static let forwarding = "Upstash-Forward-"

    public static let method = HTTP.Field.Name(unchecked: "Upstash-Method")
    public static let retries = HTTP.Field.Name(unchecked: "Upstash-Retries")
    public static let delay = HTTP.Field.Name(unchecked: "Upstash-Delay")
    public static let notBefore = HTTP.Field.Name(unchecked: "Upstash-Not-Before")
    public static let deduplicationID = HTTP.Field.Name(unchecked: "Upstash-Deduplication-Id")
    public static let contentBasedDeduplication = HTTP.Field.Name(unchecked: "Upstash-Content-Based-Deduplication")
    public static let timeout = HTTP.Field.Name(unchecked: "Upstash-Timeout")
    public static let callback = HTTP.Field.Name(unchecked: "Upstash-Callback")
    public static let failureCallback = HTTP.Field.Name(unchecked: "Upstash-Failure-Callback")
    public static let callbackRetries = HTTP.Field.Name(unchecked: "Upstash-Callback-Retries")
    public static let failureCallbackRetries = HTTP.Field.Name(unchecked: "Upstash-Failure-Callback-Retries")
    public static let flowControlKey = HTTP.Field.Name(unchecked: "Upstash-Flow-Control-Key")
    public static let flowControlValue = HTTP.Field.Name(unchecked: "Upstash-Flow-Control-Value")
    public static let label = HTTP.Field.Name(unchecked: "Upstash-Label")
    public static let telemetrySDK = HTTP.Field.Name(unchecked: "Upstash-Telemetry-Sdk")

    public static let signature = HTTP.Field.Name(unchecked: "Upstash-Signature")
    public static let messageID = HTTP.Field.Name(unchecked: "Upstash-Message-Id")
    public static let retried = HTTP.Field.Name(unchecked: "Upstash-Retried")
    public static let scheduleID = HTTP.Field.Name(unchecked: "Upstash-Schedule-Id")
    public static let caller = HTTP.Field.Name(unchecked: "Upstash-Caller-Ip")
}
