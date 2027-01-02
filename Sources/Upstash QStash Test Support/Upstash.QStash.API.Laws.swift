extension Upstash.QStash.API {
    public enum Laws {}
}

extension Upstash.QStash.API.Laws {
    public static func reads(_ call: Upstash.QStash.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Upstash.QStash.API.router)
    }
}
