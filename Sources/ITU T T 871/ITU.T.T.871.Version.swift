extension ITU.T.T.`871` {
    @frozen public struct Version: Hashable {
        public let major: UInt8
        public let minor: UInt8

        public init(major: UInt8, minor: UInt8) {
            self.major = major
            self.minor = minor
        }
    }
}

extension ITU.T.T.`871`.Version {
    public static let current = Self(major: 1, minor: 2)
}
