public import JSON

extension Microsoft.Azure.OpenAI {
    public enum FunctionShellCallEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case localEnvironmentResource(Microsoft.Azure.OpenAI.LocalEnvironmentResource)
        indirect case containerReferenceResource(Microsoft.Azure.OpenAI.ContainerReferenceResource)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallEnvironment {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") {
                    return .containerReferenceResource(try Microsoft.Azure.OpenAI.ContainerReferenceResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local") { return .localEnvironmentResource(try Microsoft.Azure.OpenAI.LocalEnvironmentResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .localEnvironmentResource(let value): try Microsoft.Azure.OpenAI.LocalEnvironmentResource.coder.json(value)
                case .containerReferenceResource(let value): try Microsoft.Azure.OpenAI.ContainerReferenceResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
