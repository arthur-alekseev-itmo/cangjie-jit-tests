class Cell {
    let value = 14
}

class Holder {
    let cell: Cell
    init(cell: Cell) {
        this.cell = cell
    }
}

main(): Int64 {
    let holder = Holder(Cell())
    println(holder.cell.value)
    return 0
}
