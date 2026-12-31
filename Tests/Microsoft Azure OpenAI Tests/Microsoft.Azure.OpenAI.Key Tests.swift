import Microsoft_Azure_OpenAI
import Testing

@Suite struct `Microsoft.Azure.OpenAI.Key Tests` {}

extension `Microsoft.Azure.OpenAI.Key Tests` {
    @Test
    func `a key shows its text in no description and no mirror`() throws {
        let key = try Microsoft.Azure.OpenAI.Key("secret-text")
        let redacted = "Microsoft.Azure.OpenAI.Key(redacted)"

        #expect(Swift.String(describing: key) == redacted)
        #expect(Swift.String(reflecting: key) == redacted)
        #expect(Mirror(reflecting: key).children.isEmpty)
    }
}
