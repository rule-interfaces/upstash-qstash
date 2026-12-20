import HTTP
import IETF_RFC_9110
import Testing
import Upstash
import Upstash_QStash

@Suite
struct `Upstash.QStash.Header Tests` {

    @Test(
        arguments: [
            (Upstash.QStash.Header.signature, "Upstash-Signature"),
            (Upstash.QStash.Header.messageID, "Upstash-Message-Id"),
            (Upstash.QStash.Header.retried, "Upstash-Retried"),
            (Upstash.QStash.Header.scheduleID, "Upstash-Schedule-Id"),
            (Upstash.QStash.Header.caller, "Upstash-Caller-Ip"),
            (Upstash.QStash.Header.method, "Upstash-Method"),
            (Upstash.QStash.Header.retries, "Upstash-Retries"),
            (Upstash.QStash.Header.delay, "Upstash-Delay"),
            (Upstash.QStash.Header.notBefore, "Upstash-Not-Before"),
            (Upstash.QStash.Header.deduplicationID, "Upstash-Deduplication-Id"),
            (Upstash.QStash.Header.contentBasedDeduplication, "Upstash-Content-Based-Deduplication"),
            (Upstash.QStash.Header.timeout, "Upstash-Timeout"),
            (Upstash.QStash.Header.callback, "Upstash-Callback"),
            (Upstash.QStash.Header.failureCallback, "Upstash-Failure-Callback"),
            (Upstash.QStash.Header.callbackRetries, "Upstash-Callback-Retries"),
            (Upstash.QStash.Header.failureCallbackRetries, "Upstash-Failure-Callback-Retries"),
            (Upstash.QStash.Header.flowControlKey, "Upstash-Flow-Control-Key"),
            (Upstash.QStash.Header.flowControlValue, "Upstash-Flow-Control-Value"),
            (Upstash.QStash.Header.label, "Upstash-Label"),
            (Upstash.QStash.Header.telemetrySDK, "Upstash-Telemetry-Sdk"),
        ]
    )
    func `each field name is spelled as QStash's documentation spells it`(name: (HTTP.Field.Name, String)) {
        #expect(name.0.description == name.1)
    }

    @Test
    func `the prefixes are QStash's`() {
        #expect(Upstash.QStash.Header.prefix == "Upstash-")
        #expect(Upstash.QStash.Header.forwarding == "Upstash-Forward-")
    }
}
