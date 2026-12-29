public import Form
public import JSON

extension Microsoft.Azure.OpenAI {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Microsoft.Azure.OpenAI {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Microsoft.Azure.OpenAI.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Microsoft.Azure.OpenAI {
    public struct Encoded<Value: JSON.Coded & Hashable & Sendable>: Hashable, Sendable {
        public var value: Value

        public init(_ value: Value) { self.value = value }
    }
}

extension Microsoft.Azure.OpenAI.Encoded: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Microsoft.Azure.OpenAI.Encoded.Fields {
    public typealias Input = Form.Node
    public typealias Output = Microsoft.Azure.OpenAI.Encoded<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape { String.fields.shape }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Microsoft.Azure.OpenAI.Encoded<Value> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a text of JSON") }
        do throws(JSON.Error) {
            return .init(try Value(jsonString: text))
        } catch {
            throw .invalid(path: [], value: text, expected: "\(Value.self)")
        }
    }

    public func serialize(_ output: borrowing Microsoft.Azure.OpenAI.Encoded<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        var bytes: [UInt8] = []
        do throws(JSON.Error) {
            JSON.Encode.encode(try output.value.json.value, into: &bytes)
        } catch {
            throw .invalid(path: [], value: "\(Value.self)", expected: "a value that has JSON")
        }
        buffer = .value(String(decoding: bytes, as: UTF8.self))
    }
}
