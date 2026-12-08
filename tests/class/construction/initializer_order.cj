func mark(value: Int64): Int64 {
    println(value)
    return value
}

class Ordered {
    let first = mark(13)
    let second = mark(17)
    init() {
        println(19)
    }
}

main(): Int64 {
    let ordered = Ordered()
    println(ordered.first + ordered.second)
    return 0
}
