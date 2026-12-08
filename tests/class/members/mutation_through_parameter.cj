class Cell {
    var value = 5
}

func update(cell: Cell) {
    cell.value += 9
}

main(): Int64 {
    let cell = Cell()
    update(cell)
    println(cell.value)
    return 0
}
