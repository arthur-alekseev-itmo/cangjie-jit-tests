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

main(): Int64 {
    var current = Cell(13)
    for (i in 0..4) {
        let previous = current
        current = Cell(20 + 7 * i)
        collect()
        if (previous.value != 13 + 7 * i) {
            throw Exception()
        }
    }
    if (current.value != 41) {
        throw Exception()
    }
    println(true)
    return 0
}
