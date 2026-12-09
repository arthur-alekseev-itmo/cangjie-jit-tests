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

main(): Int64 {
    let cell = Cell(16)
    for (i in 0..4) {
        collect()
        if (cell.value != 16 + 7 * i) {
            throw Exception()
        }
        cell.value += 7
    }
    if (cell.value != 44) {
        throw Exception()
    }
    println(true)
    return 0
}
