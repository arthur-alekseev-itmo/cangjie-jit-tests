func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

@OverflowWrapping
func testUInt8(hi: UInt8, lo: UInt8, one: UInt8, two: UInt8): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == (hi - one))
}

@OverflowWrapping
func testUInt16(hi: UInt16, lo: UInt16, one: UInt16, two: UInt16): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == (hi - one))
}

@OverflowWrapping
func testUInt32(hi: UInt32, lo: UInt32, one: UInt32, two: UInt32): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == (hi - one))
}

@OverflowWrapping
func testUInt64(hi: UInt64, lo: UInt64, one: UInt64, two: UInt64): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == (hi - one))
}

@OverflowWrapping
func testUIntNative(hi: UIntNative, lo: UIntNative, one: UIntNative, two: UIntNative): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == (hi - one))
}

main(): Int64 {
    testUInt8(UInt8.Max, UInt8.Min, 1, 2)
    testUInt16(UInt16.Max, UInt16.Min, 1, 2)
    testUInt32(UInt32.Max, UInt32.Min, 1, 2)
    testUInt64(UInt64.Max, UInt64.Min, 1, 2)
    testUIntNative(UIntNative.Max, UIntNative.Min, 1, 2)
    return 0
}
