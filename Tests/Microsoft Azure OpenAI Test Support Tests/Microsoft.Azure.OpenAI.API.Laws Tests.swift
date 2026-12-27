import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Microsoft_Azure_OpenAI
import Microsoft_Azure_OpenAI_Test_Support
import Testing

@Suite
struct `Microsoft.Azure.OpenAI.API.Laws Tests` {}

extension `Microsoft.Azure.OpenAI.API.Laws Tests` {
    static let request = Microsoft.Azure.OpenAI.API.Chat.Completions.Request.Create(
        messages: [.chatCompletionRequestUserMessage(.init(content: .text("Hello!")))],
        model: "gpt-test"
    )

    @Test
    func `a chat call is read back from what it prints`() throws {
        #expect(try Microsoft.Azure.OpenAI.API.Laws.reads(.chat(.completions(.create(Self.request)))))
        #expect(try Microsoft.Azure.OpenAI.API.Laws.reads(.chat(.completions(.createStream(Self.request)))))
    }

    @Test
    func `a file's expiry is sent as bracketed form fields`() throws {
        let create = Microsoft.Azure.OpenAI.API.Files.Request.Create(
            file: .init(name: "a.jsonl", content: []),
            purpose: .batch,
            expiresAfter: .init(seconds: 3_600)
        )
        let request = try Microsoft.Azure.OpenAI.API.router.request(for: .files(.create(create)))
        let body = String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)

        #expect(body.contains(#"name="expires_after[anchor]""#))
        #expect(body.contains(#"name="expires_after[seconds]""#))
    }

    @Test
    func `a refusal in Azure's envelope gives its code and message`() throws {
        var response = HTTP.Router.Response(
            status: .notFound,
            content: #"{"error":{"code":"DeploymentNotFound","message":"No such deployment."}}"#.utf8.map { Byte($0) }
        )
        let failure = try Microsoft.Azure.OpenAI.Failure.Refusal().parse(&response)

        #expect(
            failure == .refused(.init(message: "No such deployment.", code: "DeploymentNotFound"), .notFound)
        )
    }
}
