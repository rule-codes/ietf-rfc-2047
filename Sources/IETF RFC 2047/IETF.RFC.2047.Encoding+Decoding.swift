public import ASCII
public import Byte
import IETF_RFC_4648

extension IETF.RFC.`2047`.Encoding {

    public func decode(_ text: [ASCII.Code]) throws(IETF.RFC.`2047`.EncodedWord.Error) -> [Byte] {
        switch self {
        case .b:
            guard let octets = IETF.RFC.`4648`.Base64.decode(text) else {
                throw .invalidBase64
            }
            return octets

        case .q:
            return try Self.quoted(text)
        }
    }

    private static func quoted(_ text: [ASCII.Code]) throws(IETF.RFC.`2047`.EncodedWord.Error) -> [Byte] {
        var octets: [Byte] = []
        octets.reserveCapacity(text.count)
        let codes = text.span
        var position = 0
        while position < codes.count {
            let code = codes[position]
            switch code {
            case .underscore:
                octets.append(ASCII.Code.space.byte)
                position += 1

            case .equalsSign:
                let low = position + 2
                guard low < codes.count,
                    let octet = IETF.RFC.`4648`.Base16.decode(high: codes[low - 1], low: codes[low])
                else {
                    throw .invalidQuotedOctet
                }
                octets.append(Byte(bitPattern: octet))
                position += 3

            default:
                octets.append(code.byte)
                position += 1
            }
        }
        return octets
    }
}
