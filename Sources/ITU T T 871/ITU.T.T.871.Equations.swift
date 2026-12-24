import ITU_R_BT_601

extension ITU.T.T.`871` {
    struct Equations {
        let red: Int64
        let green: Int64
        let blue: Int64
        let total: Int64

        init(_ weights: ITU.R.BT.Weights) {
            self.red = Int64(weights.red)
            self.green = Int64(weights.green)
            self.blue = Int64(weights.blue)
            self.total = Int64(weights.total)
        }
    }
}

extension ITU.T.T.`871`.Equations {
    static let bt601 = Self(ITU.R.BT.`601`.weights)
}
