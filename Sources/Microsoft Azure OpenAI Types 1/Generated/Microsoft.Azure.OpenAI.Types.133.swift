import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopiedAccountDetails: Hashable, Sendable, JSON.Coded {
        @Named("destinationResourceId")
        public var destinationResourceId: String
        public var region: String
        public var status: Microsoft.Azure.OpenAI.CopiedAccountDetails.Status

        public init(destinationResourceId: String, region: String, status: Microsoft.Azure.OpenAI.CopiedAccountDetails.Status) {
            self.destinationResourceId = destinationResourceId
            self.region = region
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.CopiedAccountDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Completed": .completed
            case "Failed": .failed
            case "InProgress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "Completed"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CopiedAccountDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case other(String)
    }
}
