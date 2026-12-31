import Microsoft_Azure_OpenAI
import Testing

@Suite struct `Microsoft.Azure.OpenAI.Token Tests` {}

extension `Microsoft.Azure.OpenAI.Token Tests` {
    @Test
    func `a token shows its text in no description and no mirror`() throws {
        let token = try Microsoft.Azure.OpenAI.Token("secret-text")
        let redacted = "Microsoft.Azure.OpenAI.Token(redacted)"

        #expect(Swift.String(describing: token) == redacted)
        #expect(Swift.String(reflecting: token) == redacted)
        #expect(Mirror(reflecting: token).children.isEmpty)
    }
}
