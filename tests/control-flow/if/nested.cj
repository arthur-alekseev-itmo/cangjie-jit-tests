func choose(outer: Bool, inner: Bool): Int64 {
    var result: Int64 = 0
    if (outer) {
        if (inner) {
            result = 11
        } else {
            result = 12
        }
    } else {
        if (inner) {
            result = 21
        } else {
            result = 22
        }
    }
    return result
}

main(): Int64 {
    println(choose(true, true))
    println(choose(true, false))
    println(choose(false, true))
    println(choose(false, false))
    return 0
}
