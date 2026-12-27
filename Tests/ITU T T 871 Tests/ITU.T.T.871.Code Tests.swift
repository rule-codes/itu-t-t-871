import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Code Tests` {
    static func code(_ red: UInt8, _ green: UInt8, _ blue: UInt8) -> ITU.T.T.`871`.Code {
        .init(ITU.T.T.`871`.Color(red: red, green: green, blue: blue))
    }

    @Test func `every grey is its own luma with both colour differences at 128`() {
        for grey in UInt8.min...UInt8.max {
            #expect(Self.code(grey, grey, grey) == .init(luma: grey, blue: 128, red: 128))
        }
    }

    @Test func `the corners of the colour cube take the codes of T.871, 256 clamped to 255`() {
        #expect(Self.code(0, 0, 0) == .init(luma: 0, blue: 128, red: 128))
        #expect(Self.code(255, 0, 0) == .init(luma: 76, blue: 85, red: 255))
        #expect(Self.code(0, 255, 0) == .init(luma: 150, blue: 44, red: 21))
        #expect(Self.code(0, 0, 255) == .init(luma: 29, blue: 255, red: 107))
        #expect(Self.code(255, 255, 0) == .init(luma: 226, blue: 1, red: 149))
        #expect(Self.code(255, 0, 255) == .init(luma: 105, blue: 212, red: 235))
        #expect(Self.code(0, 255, 255) == .init(luma: 179, blue: 171, red: 1))
        #expect(Self.code(255, 255, 255) == .init(luma: 255, blue: 128, red: 128))
    }

    @Test func `a luma of exactly one half more than a whole number rounds up`() {
        #expect(Self.code(0, 0, 250).luma == 29)
        #expect(Self.code(0, 36, 12).luma == 23)
        #expect(Self.code(0, 156, 52).luma == 98)
        #expect(Self.code(0, 204, 68).luma == 128)
    }

    @Test func `a code is the equations of the standard in thousandths, rounded to the nearest whole number`() {
        func rounded(_ numerator: Int, _ denominator: Int) -> UInt8 {
            UInt8(clamping: max(0, 2 * numerator + denominator) / (2 * denominator))
        }
        let steps = [0, 1, 2, 63, 64, 100, 127, 128, 129, 200, 254, 255]
        for red in steps {
            for green in steps {
                for blue in steps {
                    let luma = 299 * red + 587 * green + 114 * blue
                    let code = ITU.T.T.`871`.Code(.init(red: UInt8(red), green: UInt8(green), blue: UInt8(blue)))
                    #expect(code.luma == rounded(luma, 1000))
                    #expect(code.blue == rounded(1000 * blue - luma + 128 * 1772, 1772))
                    #expect(code.red == rounded(1000 * red - luma + 128 * 1402, 1402))
                }
            }
        }
    }
}
