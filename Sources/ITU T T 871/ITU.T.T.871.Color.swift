extension ITU.T.T.`871` {
    @frozen public struct Color: Hashable {
        public let red: UInt8
        public let green: UInt8
        public let blue: UInt8

        public init(red: UInt8, green: UInt8, blue: UInt8) {
            self.red = red
            self.green = green
            self.blue = blue
        }
    }
}

extension ITU.T.T.`871`.Color {
    public init(_ code: ITU.T.T.`871`.Code) {
        let equations = ITU.T.T.`871`.Equations.bt601
        let redWeight = Int64(equations.red)
        let greenWeight = Int64(equations.green)
        let blueWeight = Int64(equations.blue)
        let total = redWeight + greenWeight + blueWeight
        let luma = Int64(code.luma)
        let blue = 2 * (total - blueWeight) * (Int64(code.blue) - 128)
        let red = 2 * (total - redWeight) * (Int64(code.red) - 128)
        self.init(
            red: UInt8(rounding: total * luma + red, over: total),
            green: UInt8(
                rounding: total * greenWeight * luma - blueWeight * blue - redWeight * red,
                over: total * greenWeight
            ),
            blue: UInt8(rounding: total * luma + blue, over: total)
        )
    }
}
