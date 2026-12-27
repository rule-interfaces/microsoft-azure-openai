public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputTextAnnotationAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var annotationIndex: Int64
        public var sequenceNumber: Int64
        public var annotation: Microsoft.Azure.OpenAI.Annotation

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, annotationIndex: Int64, sequenceNumber: Int64, annotation: Microsoft.Azure.OpenAI.Annotation) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.annotationIndex = annotationIndex
            self.sequenceNumber = sequenceNumber
            self.annotation = annotation
            self.type = .responseOutputTextAnnotationAdded
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            annotationIndex: Int64,
            sequenceNumber: Int64,
            annotation: Microsoft.Azure.OpenAI.Annotation
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.annotationIndex = annotationIndex
            self.sequenceNumber = sequenceNumber
            self.annotation = annotation
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextAnnotationAdded = "response.output_text.annotation.added"
    }
}
