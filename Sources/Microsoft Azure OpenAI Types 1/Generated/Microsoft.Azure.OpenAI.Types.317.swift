public import JSON

extension Microsoft.Azure.OpenAI {
    public enum Annotation: Hashable, Sendable, JSON.Coded {
        indirect case fileCitationBody(Microsoft.Azure.OpenAI.FileCitationBody)
        indirect case urlCitationBody(Microsoft.Azure.OpenAI.UrlCitationBody)
        indirect case containerFileCitationBody(Microsoft.Azure.OpenAI.ContainerFileCitationBody)
        indirect case filePath(Microsoft.Azure.OpenAI.FilePath)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.Annotation {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_file_citation") {
                    return .containerFileCitationBody(try Microsoft.Azure.OpenAI.ContainerFileCitationBody.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("url_citation") { return .urlCitationBody(try Microsoft.Azure.OpenAI.UrlCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_citation") { return .fileCitationBody(try Microsoft.Azure.OpenAI.FileCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_path") { return .filePath(try Microsoft.Azure.OpenAI.FilePath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileCitationBody(let value): try Microsoft.Azure.OpenAI.FileCitationBody.coder.json(value)
                case .urlCitationBody(let value): try Microsoft.Azure.OpenAI.UrlCitationBody.coder.json(value)
                case .containerFileCitationBody(let value): try Microsoft.Azure.OpenAI.ContainerFileCitationBody.coder.json(value)
                case .filePath(let value): try Microsoft.Azure.OpenAI.FilePath.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
