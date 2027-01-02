extension Upstash.QStash.Messages {
    public enum Laws {}
}

extension Upstash.QStash.Messages.Laws {
    public static func reads(_ call: Upstash.QStash.Messages.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Upstash.QStash.Messages.router)
    }
}
