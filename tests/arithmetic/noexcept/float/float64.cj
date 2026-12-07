func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testFloat64(a: Float64, b: Float64): Unit {
    check((a + b) == 9.0)
    check((a - b) == 6.0)
    check((a * b) == 11.25)
    check((a / b) == 5.0)
    check(a == a)
    check(a != b)
    check(b < a)
    check(b <= b)
    check(a > b)
    check(a >= a)
}

main(): Int64 {
    testFloat64(7.5, 1.5)
    return 0
}
