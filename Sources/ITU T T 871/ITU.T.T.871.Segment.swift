extension ITU.T.T.`871` {
    @frozen public struct Segment: Hashable {
        public let version: Version
        public let density: Density
        public let thumbnail: Thumbnail?

        public init(version: Version = .current, density: Density = .square, thumbnail: Thumbnail? = nil) {
            self.version = version
            self.density = density
            self.thumbnail = thumbnail
        }
    }
}

extension ITU.T.T.`871`.Segment {
    static let identifier: [UInt8] = [0x4A, 0x46, 0x49, 0x46, 0x00]

    public init(_ segment: ITU.T.T.`81`.Segment) throws(Error) {
        guard segment.marker.application == 0 else { throw .marker(segment.marker) }
        try self.init(parameters: segment.parameters)
    }

    public init(parameters: some Swift.Collection<UInt8>) throws(Error) {
        let bytes = Array(parameters)
        guard bytes.starts(with: Self.identifier) else { throw .identifier }
        guard bytes.count >= 14 else { throw .length(bytes.count) }
        guard let unit = ITU.T.T.`871`.Density.Unit(rawValue: bytes[7]) else { throw .unit(bytes[7]) }
        let count = Int(bytes[12]) * Int(bytes[13])
        guard bytes.count == 14 + 3 * count else { throw .length(bytes.count) }
        self.init(
            version: .init(major: bytes[5], minor: bytes[6]),
            density: .init(
                unit: unit,
                horizontal: UInt16(bytes[8]) << 8 | UInt16(bytes[9]),
                vertical: UInt16(bytes[10]) << 8 | UInt16(bytes[11])
            ),
            thumbnail: .init(
                width: bytes[12],
                height: bytes[13],
                pixels: stride(from: 14, to: bytes.count, by: 3).map { start in
                    .init(red: bytes[start], green: bytes[start + 1], blue: bytes[start + 2])
                }
            )
        )
    }

    public var parameters: [UInt8] {
        var bytes = Self.identifier
        bytes.reserveCapacity(14 + 3 * (thumbnail?.pixels.count ?? 0))
        bytes += [version.major, version.minor, density.unit.rawValue]
        for value in [density.horizontal, density.vertical] {
            bytes += [UInt8(value >> 8), UInt8(value & 0xFF)]
        }
        bytes += [thumbnail?.width ?? 0, thumbnail?.height ?? 0]
        for pixel in thumbnail?.pixels ?? [] {
            bytes += [pixel.red, pixel.green, pixel.blue]
        }
        return bytes
    }

    public var bytes: [UInt8] {
        let parameters = parameters
        let length = parameters.count + 2
        return [0xFF, 0xE0, UInt8(length >> 8), UInt8(length & 0xFF)] + parameters
    }
}
