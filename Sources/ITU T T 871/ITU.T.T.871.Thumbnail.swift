extension ITU.T.T.`871` {
    @frozen public struct Thumbnail: Hashable {
        public let width: UInt8
        public let height: UInt8
        public let pixels: [Color]

        public init?(width: UInt8, height: UInt8, pixels: [Color]) {
            let count = Int(width) * Int(height)
            guard count > 0, pixels.count == count, UInt16(exactly: 16 + 3 * count) != nil else { return nil }
            self.width = width
            self.height = height
            self.pixels = pixels
        }
    }
}
