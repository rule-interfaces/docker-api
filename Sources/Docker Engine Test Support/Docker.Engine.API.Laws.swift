public import Docker_Engine

extension Docker.Engine.API {
    public enum Laws {}
}

extension Docker.Engine.API.Laws {
    public static func reads(_ call: Docker.Engine.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Docker.Engine.API.router)
    }
}
