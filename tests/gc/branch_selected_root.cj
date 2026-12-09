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
    Cell(let value: Int64) {
    }
}

func readSelectedCell(takeFirst: Bool): Int64 {
    let selected = if (takeFirst) {
        Cell(19)
    } else {
        Cell(73)
    }
    collect()
    return selected.value
}

main(): Int64 {
    let first = readSelectedCell(true)
    let second = readSelectedCell(false)
    if (first != 19 || second != 73) {
        throw Exception()
    }
    println(true)
    return 0
}
