extension Upstash.QStash.Keys {
    public enum Laws {}
}

extension Upstash.QStash.Keys.Laws {
    public static func reads(_ call: Upstash.QStash.Keys.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Upstash.QStash.Keys.router)
    }
}
