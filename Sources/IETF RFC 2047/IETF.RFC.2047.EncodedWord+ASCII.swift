import ASCII
public import Byte
import IETF_RFC_2045

extension IETF.RFC.`2047`.EncodedWord {

    public init(_ string: some StringProtocol) throws(Error) {
        try self.init(ascii: [Byte](bitPatterns: string.utf8))
    }

    public init<Bytes: Swift.Collection>(ascii bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        let codes: [ASCII.Code]
        do throws(ASCII.Code.Error) {
            codes = try bytes.map { (byte: Byte) throws(ASCII.Code.Error) -> ASCII.Code in try ASCII.Code(byte) }
        } catch {
            throw .notASCII
        }
        guard codes.count >= 4,
            codes.first == .equalsSign, codes.dropFirst().first == .questionMark,
            codes.dropLast().last == .questionMark, codes.last == .equalsSign
        else {
            throw .missingDelimiters
        }
        let fields = codes.dropFirst(2).dropLast(2).split(separator: .questionMark, omittingEmptySubsequences: false)
        guard fields.count == 3 else {
            throw .malformedStructure
        }
        guard !fields[0].contains(.period) else {
            throw .invalidCharset
        }
        let charset: IETF.RFC.`2045`.Charset
        do throws(IETF.RFC.`2045`.Charset.Error) {
            charset = try IETF.RFC.`2045`.Charset(ascii: fields[0].map { $0.byte })
        } catch {
            throw .invalidCharset
        }
        guard fields[1].count == 1, let encoding = fields[1].first.flatMap(IETF.RFC.`2047`.Encoding.init) else {
            throw .unknownEncoding
        }
        let text = Array(fields[2])
        guard !text.isEmpty, text.allSatisfy({ $0.isVisible }) else {
            throw .invalidText
        }
        self.init(charset: charset, encoding: encoding, text: text)
    }
}
