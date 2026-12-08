class Cell {
    var value = 4
}

class Holder {
    let cell = Cell()
}

main(): Int64 {
    let left = Holder()
    let right = Holder()
    left.cell.value = 31
    println(left.cell.value)
    println(right.cell.value)
    return 0
}
