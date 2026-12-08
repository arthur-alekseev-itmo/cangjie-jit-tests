class Sum {
    let value: Int64
    init(a: Int64, b: Int64, c: Int64, d: Int64, e: Int64, f: Int64, g: Int64) {
        value = a + 2 * b + 3 * c + 4 * d + 5 * e + 6 * f + 7 * g
    }
}

main(): Int64 {
    println(Sum(1, 2, 3, 4, 5, 6, 7).value)
    return 0
}
