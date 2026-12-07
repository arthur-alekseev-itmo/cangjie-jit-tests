func sumTo(limit: Int64): Int64 {
    var i: Int64 = 0
    var sum: Int64 = 0
    while (i < limit) {
        i += 1
        sum += i
    }
    return sum
}

main(): Int64 {
    println(sumTo(0))
    println(sumTo(1))
    println(sumTo(5))
    return 0
}
