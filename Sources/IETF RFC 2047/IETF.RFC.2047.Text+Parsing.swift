public import Byte

extension IETF.RFC.`2047`.Text {

    public init<Bytes: Swift.Collection>(_ bytes: Bytes) where Bytes.Element == Byte {
        let tokens = Self.tokens(Array(bytes))
        var segments: [IETF.RFC.`2047`.Text.Segment] = []
        var text: [Byte] = []
        for (index, token) in tokens.enumerated() {
            switch token {
            case .word(let word):
                if !text.isEmpty { segments.append(.text(text)) }
                text = []
                segments.append(.word(word))

            case .text(let octets):
                text += octets

            case .space(let octets):
                let between =
                    index > tokens.startIndex && index + 1 < tokens.endIndex
                    && tokens[index - 1].isWord && tokens[index + 1].isWord
                if !between { text += octets }
            }
        }
        if !text.isEmpty { segments.append(.text(text)) }
        self.init(segments: segments)
    }

    private static func tokens(_ bytes: [Byte]) -> [Token] {
        var tokens: [Token] = []
        var rest = bytes[...]
        while let first = rest.first {
            let space = isSpace(first)
            let next = rest.drop { isSpace($0) == space }
            let run = Array(rest.dropLast(next.count))
            tokens.append(space ? .space(run) : token(run))
            rest = next
        }
        return tokens
    }

    private static func token(_ run: [Byte]) -> Token {
        do throws(IETF.RFC.`2047`.EncodedWord.Error) {
            return .word(try IETF.RFC.`2047`.EncodedWord(ascii: run))
        } catch {
            return .text(run)
        }
    }

    private static func isSpace(_ byte: Byte) -> Bool {
        switch byte.bitPattern {
        case 0x20, 0x09, 0x0D, 0x0A: true
        default: false
        }
    }
}
