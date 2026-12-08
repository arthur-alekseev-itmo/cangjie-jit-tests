class Scale {
    let factor = 3
    func power(exponent: Int64): Int64 {
        if (exponent == 0) {
            return 1
        }
        return factor * power(exponent - 1)
    }
}

main(): Int64 {
    println(Scale().power(4))
    return 0
}
