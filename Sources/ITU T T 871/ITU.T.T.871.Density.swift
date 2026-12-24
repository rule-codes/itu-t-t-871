extension ITU.T.T.`871` {
    @frozen public struct Density: Hashable {
        public let unit: Unit
        public let horizontal: UInt16
        public let vertical: UInt16

        public init(unit: Unit, horizontal: UInt16, vertical: UInt16) {
            self.unit = unit
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }
}

extension ITU.T.T.`871`.Density {
    public static let square = Self(unit: .aspect, horizontal: 1, vertical: 1)
}
