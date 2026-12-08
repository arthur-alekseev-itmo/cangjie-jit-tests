class Cell {
    let value: Int64
    init(value: Int64) {
        this.value = value
    }
}

class Holder {
    var cell = Cell(7)
}

main(): Int64 {
    let holder = Holder()
    let previous = holder.cell
    holder.cell = Cell(23)
    println(previous.value)
    println(holder.cell.value)
    return 0
}
