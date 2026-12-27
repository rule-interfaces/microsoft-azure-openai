extension Microsoft.Azure.OpenAI {
    public struct Token: Sendable, Equatable {
        package let text: String

        public init(_ text: String) throws(Microsoft.Azure.OpenAI.Token.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.Token: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "Microsoft.Azure.OpenAI.Token(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}

extension Microsoft.Azure.OpenAI.Token: Swift.Hashable {}
