func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testInt8(a: Int8): Unit {
    check((-a) == 21)
}

func testInt32(a: Int32): Unit {
    check((-a) == 21)
}

func testInt64(a: Int64): Unit {
    check((-a) == 21)
}

func testIntNative(a: IntNative): Unit {
    check((-a) == 21)
}

main(): Int64 {
    testInt8(-21)
    testInt32(-21)
    testInt64(-21)
    testIntNative(-21)
    return 0
}
