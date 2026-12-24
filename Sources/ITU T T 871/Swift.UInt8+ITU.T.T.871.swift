extension UInt8 {
    init(rounding numerator: Int64, over denominator: Int64) {
        self.init(clamping: Swift.max(0, 2 * numerator + denominator) / (2 * denominator))
    }
}
