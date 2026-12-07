func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

@OverflowWrapping
func testInt8(hi: Int8, lo: Int8, one: Int8, two: Int8): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == -2)
}

@OverflowWrapping
func testInt32(hi: Int32, lo: Int32, one: Int32, two: Int32): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == -2)
}

@OverflowWrapping
func testInt64(hi: Int64, lo: Int64, one: Int64, two: Int64): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == -2)
}

@OverflowWrapping
func testIntNative(hi: IntNative, lo: IntNative, one: IntNative, two: IntNative): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == -2)
}

main(): Int64 {
    testInt8(Int8.Max, Int8.Min, 1, 2)
    testInt32(Int32.Max, Int32.Min, 1, 2)
    testInt64(Int64.Max, Int64.Min, 1, 2)
    testIntNative(IntNative.Max, IntNative.Min, 1, 2)
    return 0
}
