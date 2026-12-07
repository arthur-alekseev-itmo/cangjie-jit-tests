func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testFloat32(a: Float32, b: Float32): Unit {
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
    testFloat32(7.5, 1.5)
    return 0
}
