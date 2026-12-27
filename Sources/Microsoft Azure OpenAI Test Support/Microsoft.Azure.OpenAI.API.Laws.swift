public import Microsoft_Azure_OpenAI

extension Microsoft.Azure.OpenAI.API {
    public enum Laws {}
}

extension Microsoft.Azure.OpenAI.API.Laws {
    public static func reads(_ call: Microsoft.Azure.OpenAI.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Microsoft.Azure.OpenAI.API.router)
    }
}
