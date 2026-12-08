class Sequence {
    static var next: Int64
    static init() {
        next = 30
    }
    let id: Int64
    init() {
        id = next
        next += 1
    }
}

main(): Int64 {
    let first = Sequence()
    let second = Sequence()
    println(first.id)
    println(second.id)
    println(Sequence.next)
    return 0
}
