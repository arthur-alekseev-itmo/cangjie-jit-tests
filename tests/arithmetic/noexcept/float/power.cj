func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func integerPower(base: Float64, exponent: Int64): Float64 {
    return base ** exponent
}

func floatPower(base: Float64, exponent: Float64): Float64 {
    return base ** exponent
}

main(): Int64 {
    check(integerPower(2.0, -3) == 0.125)
    check(floatPower(16.0, 0.5) == 4.0)
    return 0
}
