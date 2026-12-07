func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testInt8(a: Int8, b: Int8, shift: UInt8): Unit {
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

func testInt32(a: Int32, b: Int32, shift: UInt8): Unit {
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

func testInt64(a: Int64, b: Int64, shift: UInt8): Unit {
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

func testIntNative(a: IntNative, b: IntNative, shift: UInt8): Unit {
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
    testInt8(-21, 5, 2)
    testInt32(-21, 5, 2)
    testInt64(-21, 5, 2)
    testIntNative(-21, 5, 2)
    return 0
}
