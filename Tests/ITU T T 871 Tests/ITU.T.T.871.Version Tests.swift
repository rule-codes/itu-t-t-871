import ITU_T_T_871
import Testing

@Suite struct `ITU.T.T.871.Version Tests` {
    @Test func `the current version is 1.02`() {
        #expect(ITU.T.T.`871`.Version.current == .init(major: 1, minor: 2))
    }
}
