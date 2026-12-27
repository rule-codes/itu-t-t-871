#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ITU_T_T_871
    import Testing

    extension Allocations {
        private static let segment = ITU.T.T.`871`.Segment(
            thumbnail: .init(width: 20, height: 10, pixels: .init(repeating: .init(red: 1, green: 2, blue: 3), count: 200))
        )

        @Test
        func `A segment is read into the array of pixels it keeps`() {
            let parameters = Self.segment.parameters
            Self.record("ITU.T.T.`871`.Segment.init(parameters:)", expected: 1) {
                do { Benchmark.consume(try ITU.T.T.`871`.Segment(parameters: parameters)) } catch {}
            }
        }

        @Test
        func `A segment with a thumbnail is written with its marker`() {
            Self.record("ITU.T.T.`871`.Segment.bytes", expected: 3) {
                Benchmark.consume(Self.segment.bytes)
            }
        }
    }
#endif
