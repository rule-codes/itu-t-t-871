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
        let redWeight = Int64(equations.red)
        let greenWeight = Int64(equations.green)
        let blueWeight = Int64(equations.blue)
        let total = redWeight + greenWeight + blueWeight
        let red = Int64(color.red)
        let blue = Int64(color.blue)
        let luma = redWeight * red + greenWeight * Int64(color.green) + blueWeight * blue
        let blueSpan = 2 * (total - blueWeight)
        let redSpan = 2 * (total - redWeight)
        self.init(
            luma: UInt8(rounding: luma, over: total),
            blue: UInt8(rounding: total * blue - luma + 128 * blueSpan, over: blueSpan),
            red: UInt8(rounding: total * red - luma + 128 * redSpan, over: redSpan)
        )
    }
}
