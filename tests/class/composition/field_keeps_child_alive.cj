class Cell {
    let value = 57
}

class Holder {
    let cell: Cell
    init(cell: Cell) {
        this.cell = cell
    }
}

func create(): Holder {
    return Holder(Cell())
}

func temporary(): Int64 {
    return Cell().value
}

main(): Int64 {
    let holder = create()
    println(temporary())
    println(holder.cell.value)
    return 0
}
