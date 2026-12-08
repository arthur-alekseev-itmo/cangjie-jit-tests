class Pair {
    let first: Int64
    let second: Int64
    init(value: Int64) {
        first = value
        second = value
    }
    init(first: Int64, second: Int64) {
        this.first = first
        this.second = second
    }
}

main(): Int64 {
    let same = Pair(5)
    let mixed = Pair(2, 8)
    println(same.first + same.second)
    println(mixed.first * 10 + mixed.second)
    return 0
}
