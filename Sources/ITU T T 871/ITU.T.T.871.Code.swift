extension ITU.T.T.`871` {
    @frozen public struct Code: Hashable {
        public let luma: UInt8
        public let blue: UInt8
        public let red: UInt8

        public init(luma: UInt8, blue: UInt8, red: UInt8) {
            self.luma = luma
            self.blue = blue
            self.red = red
        }
    }
}

extension ITU.T.T.`871`.Code {
    public init(_ color: ITU.T.T.`871`.Color) {
        let equations = ITU.T.T.`871`.Equations.bt601
        let total = equations.total
        let red = Int64(color.red)
        let blue = Int64(color.blue)
        let luma = equations.red * red + equations.green * Int64(color.green) + equations.blue * blue
        let blueSpan = 2 * (total - equations.blue)
        let redSpan = 2 * (total - equations.red)
        self.init(
            luma: .init(rounding: luma, over: total),
            blue: .init(rounding: total * blue - luma + 128 * blueSpan, over: blueSpan),
            red: .init(rounding: total * red - luma + 128 * redSpan, over: redSpan)
        )
    }
}
