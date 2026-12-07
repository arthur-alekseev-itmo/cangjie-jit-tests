func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testInt8(a: Int8): Unit {
    check((!a) == 20)
}

func testInt32(a: Int32): Unit {
    check((!a) == 20)
}

func testInt64(a: Int64): Unit {
    check((!a) == 20)
}

func testIntNative(a: IntNative): Unit {
    check((!a) == 20)
}

func testUInt8(a: UInt8): Unit {
    check((!a) == (UInt8.Max - a))
}

func testUInt16(a: UInt16): Unit {
    check((!a) == (UInt16.Max - a))
}

func testUInt32(a: UInt32): Unit {
    check((!a) == (UInt32.Max - a))
}

func testUInt64(a: UInt64): Unit {
    check((!a) == (UInt64.Max - a))
}

func testUIntNative(a: UIntNative): Unit {
    check((!a) == (UIntNative.Max - a))
}

main(): Int64 {
    testInt8(-21)
    testInt32(-21)
    testInt64(-21)
    testIntNative(-21)
    testUInt8(41)
    testUInt16(41)
    testUInt32(41)
    testUInt64(41)
    testUIntNative(41)
    return 0
}
