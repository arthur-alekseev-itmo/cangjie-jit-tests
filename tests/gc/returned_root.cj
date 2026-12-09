import std.runtime.{gc, getGCCount}

func collect(): Unit {
    let before = getGCCount()
    gc(heavy: true)
    for (_ in 0..100_000_000) {
        if (getGCCount() > before) {
            return
        }
    }
    throw TimeoutException()
}

class Cell {
    Cell(var value: Int64) {
    }
}

func makeCell(value: Int64): Cell {
    return Cell(value)
}

func makeCellAfterCollection(value: Int64): Cell {
    let cell = makeCell(value)
    collect()
    return cell
}

main(): Int64 {
    let first = makeCellAfterCollection(23)
    let second = makeCellAfterCollection(71)
    first.value += 7
    if (first.value != 30 || second.value != 71) {
        throw Exception()
    }
    println(true)
    return 0
}
