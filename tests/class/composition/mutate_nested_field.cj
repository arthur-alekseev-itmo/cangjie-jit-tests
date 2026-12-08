class Cell {
    var value = 3
}

class Middle {
    let cell = Cell()
}

class Outer {
    let middle = Middle()
}

main(): Int64 {
    let outer = Outer()
    outer.middle.cell.value += 16
    println(outer.middle.cell.value)
    return 0
}
