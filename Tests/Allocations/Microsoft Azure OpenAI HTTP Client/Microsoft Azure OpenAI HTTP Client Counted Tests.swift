#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_OpenAI
    import Microsoft_Azure_OpenAI_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let endpoint = IETF.RFC.`3986`.URI(unchecked: "https://shop.openai.azure.com")
            do throws(Microsoft.Azure.OpenAI.Key.Error) {
                let key = try Microsoft.Azure.OpenAI.Key("key")
                Self.record("Microsoft.Azure.OpenAI.client(key:endpoint:over:)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Microsoft.Azure.OpenAI.client(key: key, endpoint: endpoint, over: network))
                    } catch {}
                }
            } catch {}
        }

        @Test
        func `Client with a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let endpoint = IETF.RFC.`3986`.URI(unchecked: "https://shop.openai.azure.com")
            do throws(Microsoft.Azure.OpenAI.Token.Error) {
                let token = try Microsoft.Azure.OpenAI.Token("token")
                Self.record("Microsoft.Azure.OpenAI.client(token:endpoint:over:)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Microsoft.Azure.OpenAI.client(token: token, endpoint: endpoint, over: network))
                    } catch {}
                }
            } catch {}
        }
    }
#endif
