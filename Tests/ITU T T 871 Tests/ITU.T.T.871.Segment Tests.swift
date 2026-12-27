import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Segment Tests` {
    static let plain: [UInt8] = [0x4A, 0x46, 0x49, 0x46, 0x00, 1, 2, 1, 0x01, 0x2C, 0x00, 0x48, 0, 0]

    static func changed(_ index: Int, to value: UInt8) -> [UInt8] {
        var bytes = plain
        bytes[index] = value
        return bytes
    }

    @Test func `a segment has its version, its density and no thumbnail`() throws {
        let segment = try ITU.T.T.`871`.Segment(parameters: Self.plain)
        #expect(segment.version == .init(major: 1, minor: 2))
        #expect(segment.density == .init(unit: .inch, horizontal: 300, vertical: 72))
        #expect(segment.thumbnail == nil)
        #expect(segment.parameters == Self.plain)
    }

    @Test func `a new segment is version 1.02 with square pixels, written with its marker and length`() {
        #expect(
            ITU.T.T.`871`.Segment().bytes == [
                0xFF, 0xE0, 0x00, 0x10, 0x4A, 0x46, 0x49, 0x46, 0x00, 1, 2, 0, 0, 1, 0, 1, 0, 0,
            ]
        )
    }

    @Test func `a thumbnail is read and written row by row as red, green and blue`() throws {
        let bytes = Self.plain.dropLast(2) + [2, 1, 10, 20, 30, 40, 50, 60]
        let segment = try ITU.T.T.`871`.Segment(parameters: bytes)
        let thumbnail = try #require(segment.thumbnail)
        #expect(thumbnail.width == 2 && thumbnail.height == 1)
        #expect(thumbnail.pixels == [.init(red: 10, green: 20, blue: 30), .init(red: 40, green: 50, blue: 60)])
        #expect(segment.parameters == Array(bytes))
        #expect(segment.bytes.prefix(4) == [0xFF, 0xE0, 0x00, 0x16])
    }

    @Test func `the segment is found in a JPEG file, and a segment of another marker is refused`() throws {
        let file: [UInt8] = [0xFF, 0xD8] + ITU.T.T.`871`.Segment().bytes + [0xFF, 0xFE, 0x00, 0x02, 0xFF, 0xD9]
        let segments = try ITU.T.T.`81`.Structure(parsing: file).segments
        #expect(try ITU.T.T.`871`.Segment(segments[1]) == ITU.T.T.`871`.Segment())
        #expect(throws: ITU.T.T.`871`.Segment.Error.marker(.comment)) { try ITU.T.T.`871`.Segment(segments[2]) }
    }

    @Test func `an identifier other than JFIF and a zero byte is refused`() {
        #expect(throws: ITU.T.T.`871`.Segment.Error.identifier) {
            try ITU.T.T.`871`.Segment(parameters: Self.changed(3, to: 0x58))
        }
        #expect(throws: ITU.T.T.`871`.Segment.Error.identifier) {
            try ITU.T.T.`871`.Segment(parameters: Self.changed(4, to: 0x01))
        }
        #expect(throws: ITU.T.T.`871`.Segment.Error.identifier) { try ITU.T.T.`871`.Segment(parameters: []) }
    }

    @Test func `a segment that is shorter or longer than its thumbnail needs is refused`() {
        #expect(throws: ITU.T.T.`871`.Segment.Error.length(13)) {
            try ITU.T.T.`871`.Segment(parameters: Self.plain.dropLast())
        }
        #expect(throws: ITU.T.T.`871`.Segment.Error.length(16)) {
            try ITU.T.T.`871`.Segment(parameters: Self.plain.dropLast(2) + [1, 1, 0, 0])
        }
        #expect(throws: ITU.T.T.`871`.Segment.Error.length(15)) {
            try ITU.T.T.`871`.Segment(parameters: Self.plain + [0])
        }
    }

    @Test func `a thumbnail too large for the length field of a segment is refused`() {
        let bytes = Self.plain.prefix(12) + [210, 104] + [UInt8](repeating: 0, count: 3 * 21_840)
        #expect(throws: ITU.T.T.`871`.Segment.Error.length(65_534)) { try ITU.T.T.`871`.Segment(parameters: bytes) }
    }

    @Test func `the density units are 0, 1 and 2, and another is refused`() throws {
        #expect(try ITU.T.T.`871`.Segment(parameters: Self.changed(7, to: 0)).density.unit == .aspect)
        #expect(try ITU.T.T.`871`.Segment(parameters: Self.changed(7, to: 2)).density.unit == .centimetre)
        #expect(throws: ITU.T.T.`871`.Segment.Error.unit(3)) {
            try ITU.T.T.`871`.Segment(parameters: Self.changed(7, to: 3))
        }
    }
}
