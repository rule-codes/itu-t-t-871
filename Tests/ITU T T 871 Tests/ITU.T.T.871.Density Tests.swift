import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Density Tests` {
    @Test func `square pixels are an aspect ratio of 1 to 1`() {
        #expect(ITU.T.T.`871`.Density.square == .init(unit: .aspect, horizontal: 1, vertical: 1))
    }
}
