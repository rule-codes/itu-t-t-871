extension ITU.T.T.`871`.Segment {
    @frozen public enum Error: Swift.Error, Hashable {
        case marker(ITU.T.T.`81`.Marker)
        case identifier
        case length(Int)
        case unit(UInt8)
    }
}
