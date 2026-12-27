extension Microsoft.Azure.OpenAI {
    public struct Key: Sendable, Equatable {
        package let text: String

        public init(_ text: String) throws(Microsoft.Azure.OpenAI.Key.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.Key: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "Microsoft.Azure.OpenAI.Key(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}

extension Microsoft.Azure.OpenAI.Key: Swift.Hashable {}
