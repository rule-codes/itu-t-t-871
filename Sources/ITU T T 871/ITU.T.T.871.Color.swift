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
        let total = equations.total
        let luma = Int64(code.luma)
        let blue = 2 * (total - equations.blue) * (Int64(code.blue) - 128)
        let red = 2 * (total - equations.red) * (Int64(code.red) - 128)
        self.init(
            red: .init(rounding: total * luma + red, over: total),
            green: .init(
                rounding: total * equations.green * luma - equations.blue * blue - equations.red * red,
                over: total * equations.green
            ),
            blue: .init(rounding: total * luma + blue, over: total)
        )
    }
}
