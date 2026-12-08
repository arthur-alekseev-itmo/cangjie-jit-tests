class Cell {
    let value: Int64
    init(value: Int64) {
        this.value = value
    }
}

class Pair {
    var left = Cell(12)
    var right = Cell(35)
    func swap() {
        let previous = left
        left = right
        right = previous
    }
}

main(): Int64 {
    let pair = Pair()
    pair.swap()
    println(pair.left.value)
    println(pair.right.value)
    return 0
}
