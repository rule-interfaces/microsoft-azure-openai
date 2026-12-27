public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchApproximateLocation: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchApproximateLocation.TypeValue
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
            self.type = .approximate
        }

        private init(type: Microsoft.Azure.OpenAI.WebSearchApproximateLocation.TypeValue, country: String?, region: String?, city: String?, timezone: String?) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchApproximateLocation.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchApproximateLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}
