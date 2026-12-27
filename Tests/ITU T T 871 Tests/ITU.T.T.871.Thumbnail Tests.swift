import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Thumbnail Tests` {
    static func thumbnail(_ width: UInt8, _ height: UInt8, count: Int) -> ITU.T.T.`871`.Thumbnail? {
        .init(
            width: width,
            height: height,
            pixels: .init(repeating: .init(red: 1, green: 2, blue: 3), count: count)
        )
    }

    @Test func `a thumbnail has as many pixels as its width times its height`() {
        #expect(Self.thumbnail(3, 2, count: 6)?.pixels.count == 6)
        #expect(Self.thumbnail(3, 2, count: 5) == nil)
        #expect(Self.thumbnail(0, 2, count: 0) == nil)
    }

    @Test func `the largest thumbnail fills a segment of 65,530 bytes, and a larger one is none`() throws {
        let largest = try #require(Self.thumbnail(122, 179, count: 21_838))
        let segment = ITU.T.T.`871`.Segment(thumbnail: largest)
        #expect(segment.bytes.prefix(4) == [0xFF, 0xE0, 0xFF, 0xFA])
        #expect(try ITU.T.T.`871`.Segment(parameters: segment.parameters) == segment)
        #expect(Self.thumbnail(210, 104, count: 21_840) == nil)
    }
}
