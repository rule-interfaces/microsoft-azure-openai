#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Microsoft_Azure_OpenAI

    extension Microsoft.Azure.OpenAI {
        public static func client(
            key: Microsoft.Azure.OpenAI.Key,
            endpoint: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try placed(client, at: endpoint)
                .header(IETF.RFC.`9110`.Field(name: "api-key", value: .init(key.text)))
        }

        public static func client(
            token: Microsoft.Azure.OpenAI.Token,
            endpoint: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.text)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try placed(client, at: endpoint).bearer(bearer)
        }

        private static func placed(_ client: HTTP.Client, at endpoint: IETF.RFC.`3986`.URI) -> HTTP.Client {
            client.prepared { request throws(HTTP.Client.Error) in
                guard case .origin(let path, let query) = request.target else {
                    throw .malformed
                }
                var segments = endpoint.path.segments.filter { !$0.isEmpty }
                segments += ["openai", "v1"]
                var request = request
                do {
                    let joined = try IETF.RFC.`3986`.URI.Path(segments: segments + path)
                    request.target = .resource(try endpoint.settingPath(joined).settingQuery(query))
                } catch {
                    throw .malformed
                }
                return request
            }
        }
    }
#endif
