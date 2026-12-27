extension UInt8 {
    init(rounding numerator: Int64, over denominator: Int64) {
        let numerator = Swift.max(0, numerator &+ denominator / 2)
        self.init(clamping: numerator.dividedReportingOverflow(by: denominator).partialValue)
    }
}
