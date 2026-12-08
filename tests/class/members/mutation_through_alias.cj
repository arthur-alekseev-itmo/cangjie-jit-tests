class Cell {
    var value = 4
}

main(): Int64 {
    let first = Cell()
    let alias = first
    alias.value = 22
    println(first.value)
    first.value = 30
    println(alias.value)
    return 0
}
