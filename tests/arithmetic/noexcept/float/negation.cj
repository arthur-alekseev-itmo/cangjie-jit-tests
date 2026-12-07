func check(ok: Bool): Unit {
    if (ok) {
        println(1)
    } else {
        println(0)
    }
}

func testFloat32(a: Float32): Unit {
    check((-a) == -7.5)
}

func testFloat64(a: Float64): Unit {
    check((-a) == -7.5)
}

main(): Int64 {
    testFloat32(7.5)
    testFloat64(7.5)
    return 0
}
