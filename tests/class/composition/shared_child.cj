class Cell {
    var value = 1
}

class Holder {
    let cell: Cell
    init(cell: Cell) {
        this.cell = cell
    }
}

main(): Int64 {
    let child = Cell()
    let left = Holder(child)
    let right = Holder(child)
    left.cell.value = 27
    println(right.cell.value)
    return 0
}
