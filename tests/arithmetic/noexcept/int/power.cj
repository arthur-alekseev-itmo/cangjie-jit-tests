func power(base: Int64, exponent: UInt64): Int64 {
    return base ** exponent
}

main(): Int64 {
    println(power(-3, 5))
    println(power(7, 0))
    return 0
}
