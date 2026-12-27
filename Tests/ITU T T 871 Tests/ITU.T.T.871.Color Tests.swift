import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Color Tests` {
    static func color(_ luma: UInt8, _ blue: UInt8, _ red: UInt8) -> ITU.T.T.`871`.Color {
        .init(ITU.T.T.`871`.Code(luma: luma, blue: blue, red: red))
    }

    @Test func `a code without colour difference is the grey of its luma`() {
        for luma in UInt8.min...UInt8.max {
            #expect(Self.color(luma, 128, 128) == .init(red: luma, green: luma, blue: luma))
        }
    }

    @Test func `the corners of the code cube are clamped to 0 and 255`() {
        #expect(Self.color(0, 0, 0) == .init(red: 0, green: 135, blue: 0))
        #expect(Self.color(255, 0, 0) == .init(red: 76, green: 255, blue: 28))
        #expect(Self.color(0, 255, 0) == .init(red: 0, green: 48, blue: 225))
        #expect(Self.color(0, 0, 255) == .init(red: 178, green: 0, blue: 0))
        #expect(Self.color(255, 255, 0) == .init(red: 76, green: 255, blue: 255))
        #expect(Self.color(255, 0, 255) == .init(red: 255, green: 208, blue: 28))
        #expect(Self.color(0, 255, 255) == .init(red: 178, green: 0, blue: 225))
        #expect(Self.color(255, 255, 255) == .init(red: 255, green: 121, blue: 255))
    }

    @Test func `the corners of the colour cube come back within one step`() {
        #expect(Self.color(76, 85, 255) == .init(red: 254, green: 0, blue: 0))
        #expect(Self.color(150, 44, 21) == .init(red: 0, green: 255, blue: 1))
        #expect(Self.color(29, 255, 107) == .init(red: 0, green: 0, blue: 254))
        #expect(Self.color(226, 1, 149) == .init(red: 255, green: 255, blue: 1))
        #expect(Self.color(105, 212, 235) == .init(red: 255, green: 0, blue: 254))
        #expect(Self.color(179, 171, 1) == .init(red: 1, green: 255, blue: 255))
    }

    @Test func `a colour is the equations of the standard in thousandths, rounded to the nearest whole number`() {
        func rounded(_ numerator: Int, _ denominator: Int) -> UInt8 {
            UInt8(clamping: max(0, 2 * numerator + denominator) / (2 * denominator))
        }
        let steps = [0, 1, 2, 63, 64, 100, 127, 128, 129, 200, 254, 255]
        for luma in steps {
            for blue in steps {
                for red in steps {
                    let (toBlue, toRed) = (1772 * (blue - 128), 1402 * (red - 128))
                    let color = Self.color(UInt8(luma), UInt8(blue), UInt8(red))
                    #expect(color.red == rounded(1000 * luma + toRed, 1000))
                    #expect(color.green == rounded(587_000 * luma - 114 * toBlue - 299 * toRed, 587_000))
                    #expect(color.blue == rounded(1000 * luma + toBlue, 1000))
                }
            }
        }
    }
}
