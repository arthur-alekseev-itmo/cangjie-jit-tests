func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testUInt8(a: UInt8, b: UInt8, shift: UInt8): Unit {
    check((a + b) == 46)
    check((a - b) == 36)
    check((a * b) == 205)
    check((a / b) == 8)
    check((a % b) == 1)
    check((a & b) == 1)
    check((a | b) == 45)
    check((a ^ b) == 44)
    check((a << shift) == 164)
    check((a >> shift) == 10)
    check(a == a)
    check(a != b)
    check(b < a)
    check(a <= a)
    check(a > b)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

func testUInt16(a: UInt16, b: UInt16, shift: UInt8): Unit {
    check((a + b) == 46)
    check((a - b) == 36)
    check((a * b) == 205)
    check((a / b) == 8)
    check((a % b) == 1)
    check((a & b) == 1)
    check((a | b) == 45)
    check((a ^ b) == 44)
    check((a << shift) == 164)
    check((a >> shift) == 10)
    check(a == a)
    check(a != b)
    check(b < a)
    check(a <= a)
    check(a > b)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

func testUInt32(a: UInt32, b: UInt32, shift: UInt8): Unit {
    check((a + b) == 46)
    check((a - b) == 36)
    check((a * b) == 205)
    check((a / b) == 8)
    check((a % b) == 1)
    check((a & b) == 1)
    check((a | b) == 45)
    check((a ^ b) == 44)
    check((a << shift) == 164)
    check((a >> shift) == 10)
    check(a == a)
    check(a != b)
    check(b < a)
    check(a <= a)
    check(a > b)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

func testUInt64(a: UInt64, b: UInt64, shift: UInt8): Unit {
    check((a + b) == 46)
    check((a - b) == 36)
    check((a * b) == 205)
    check((a / b) == 8)
    check((a % b) == 1)
    check((a & b) == 1)
    check((a | b) == 45)
    check((a ^ b) == 44)
    check((a << shift) == 164)
    check((a >> shift) == 10)
    check(a == a)
    check(a != b)
    check(b < a)
    check(a <= a)
    check(a > b)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

func testUIntNative(a: UIntNative, b: UIntNative, shift: UInt8): Unit {
    check((a + b) == 46)
    check((a - b) == 36)
    check((a * b) == 205)
    check((a / b) == 8)
    check((a % b) == 1)
    check((a & b) == 1)
    check((a | b) == 45)
    check((a ^ b) == 44)
    check((a << shift) == 164)
    check((a >> shift) == 10)
    check(a == a)
    check(a != b)
    check(b < a)
    check(a <= a)
    check(a > b)
    check(b >= b)
    var counter = a
    counter++
    check(counter == a + 1)
    counter--
    check(counter == a)
}

main(): Int64 {
    testUInt8(41, 5, 2)
    testUInt16(41, 5, 2)
    testUInt32(41, 5, 2)
    testUInt64(41, 5, 2)
    testUIntNative(41, 5, 2)
    return 0
}
