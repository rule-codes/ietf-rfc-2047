#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Byte
    import IETF_RFC_2045
    import IETF_RFC_2047
    import Testing

    extension Allocations {
        @Test func `IETF.RFC.2047.Encoding.init(_:)`() throws {
            let code = try ASCII.Code(Byte(bitPattern: 0x51))
            Self.record("IETF.RFC.`2047`.Encoding.init(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`2047`.Encoding(code))
            }
        }

        @Test func `IETF.RFC.2047.Encoding.decode(_:)`() throws {
            let word = try IETF.RFC.`2047`.EncodedWord("=?US-ASCII?Q?Keith_Moore?=")
            Self.record("IETF.RFC.`2047`.Encoding.decode(_:)", expected: 1) {
                do { Benchmark.consume(try word.encoding.decode(word.text)) } catch {}
            }
        }

        @Test func `IETF.RFC.2047.EncodedWord.init(_:)`() {
            Self.record("IETF.RFC.`2047`.EncodedWord.init(_:)", expected: 26) {
                do { Benchmark.consume(try IETF.RFC.`2047`.EncodedWord("=?US-ASCII?Q?Keith_Moore?=")) } catch {}
            }
        }

        @Test func `IETF.RFC.2047.EncodedWord.init(ascii:)`() {
            let bytes = [Byte](utf8: "=?US-ASCII?Q?Keith_Moore?=")
            Self.record("IETF.RFC.`2047`.EncodedWord.init(ascii:)", expected: 51) {
                do { Benchmark.consume(try IETF.RFC.`2047`.EncodedWord(ascii: bytes)) } catch {}
            }
        }

        @Test func `IETF.RFC.2047.EncodedWord.init(charset:encoding:text:)`() throws {
            let word = try IETF.RFC.`2047`.EncodedWord("=?US-ASCII?Q?Keith_Moore?=")
            let charset = word.charset
            let text = word.text
            Self.record("IETF.RFC.`2047`.EncodedWord.init(charset:encoding:text:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`2047`.EncodedWord(charset: charset, encoding: .q, text: text))
            }
        }

        @Test func `IETF.RFC.2047.EncodedWord.octets`() throws {
            let word = try IETF.RFC.`2047`.EncodedWord("=?US-ASCII?Q?Keith_Moore?=")
            Self.record("IETF.RFC.`2047`.EncodedWord.octets", expected: 1) {
                do { Benchmark.consume(try word.octets) } catch {}
            }
        }

        @Test func `IETF.RFC.2047.Text.init(_:)`() {
            let bytes = [Byte](utf8: "Hello =?US-ASCII?Q?Keith_Moore?= there")
            Self.record("IETF.RFC.`2047`.Text.init(_:)", expected: 45) {
                Benchmark.consume(IETF.RFC.`2047`.Text(bytes))
            }
        }

        @Test func `IETF.RFC.2047.Text.init(segments:)`() {
            let segments = IETF.RFC.`2047`.Text([Byte](utf8: "Hello =?US-ASCII?Q?Keith_Moore?=")).segments
            Self.record("IETF.RFC.`2047`.Text.init(segments:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`2047`.Text(segments: segments))
            }
        }
    }
#endif
