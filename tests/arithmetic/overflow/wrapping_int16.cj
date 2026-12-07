// SKIP: TODO: Float16/Int16

func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

@OverflowWrapping
func testInt16(hi: Int16, lo: Int16, one: Int16, two: Int16): Unit {
    check((hi + one) == lo)
    check((lo - one) == hi)
    check((hi * two) == -2)
}

main(): Int64 {
    testInt16(Int16.Max, Int16.Min, 1, 2)
    return 0
}
