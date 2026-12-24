import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Density.Unit Tests` {
    @Test func `the units are 0 for an aspect ratio, 1 for dots per inch and 2 per centimetre`() {
        #expect(
            (UInt8.min...UInt8.max).compactMap(ITU.T.T.`871`.Density.Unit.init(rawValue:)) == [
                .aspect, .inch, .centimetre,
            ]
        )
    }
}
