import ITU_R_BT_601

extension ITU.T.T.`871` {
    struct Equations {
        let red: UInt16
        let green: UInt16
        let blue: UInt16

        init(_ weights: ITU.R.BT.Weights) {
            self.red = UInt16(truncatingIfNeeded: weights.red)
            self.green = UInt16(truncatingIfNeeded: weights.green)
            self.blue = UInt16(truncatingIfNeeded: weights.blue)
        }
    }
}

extension ITU.T.T.`871`.Equations {
    static let bt601 = Self(ITU.R.BT.`601`.weights)
}
