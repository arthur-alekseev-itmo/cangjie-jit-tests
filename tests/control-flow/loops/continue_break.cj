func collect(limit: Int64, stop: Int64): Int64 {
    var i: Int64 = 0
    var digits: Int64 = 0
    while (i < limit) {
        i += 1
        if (i == stop) {
            break
        }
        if (i % 2 == 0) {
            continue
        }
        digits = digits * 10 + i
    }
    return digits
}

main(): Int64 {
    println(collect(7, 1))
    println(collect(7, 4))
    println(collect(7, 9))
    return 0
}
