// SKIP: TODO: Float16/Int16

func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testInt16(a: Int16, b: Int16, shift: UInt8): Unit {
    check((a + b) == -16)
    check((a - b) == -26)
    check((a * b) == -105)
    check((a / b) == -4)
    check((a % b) == -1)
    check((a & b) == 1)
    check((a | b) == -17)
    check((a ^ b) == -18)
    check((a << shift) == -84)
    check((a >> shift) == -6)
    check((!a) == 20)
    check((-a) == 21)
    check(a == a)
    check(a != b)
    check(a < b)
    check(a <= a)
    check(b > a)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

main(): Int64 {
    testInt16(-21, 5, 2)
    return 0
}
