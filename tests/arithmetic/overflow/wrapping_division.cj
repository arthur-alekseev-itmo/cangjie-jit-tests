func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

@OverflowWrapping
func testDivision(minimum: Int64, minusOne: Int64): Unit {
    check((minimum / minusOne) == minimum)
    check((minimum % minusOne) == 0)
}

main(): Int64 {
    testDivision(Int64.Min, -1)
    return 0
}
