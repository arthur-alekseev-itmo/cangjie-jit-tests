class Multiplier {
    let factor: Int64
    init(factor: Int64) {
        this.factor = factor
    }
    func apply(value: Int64): Int64 {
        return factor * value
    }
}

main(): Int64 {
    let multiplier = Multiplier(7)
    println(multiplier.apply(6))
    println(multiplier.apply(2))
    return 0
}
