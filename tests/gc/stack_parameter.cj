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

func readAfterCollection(a: Int64, b: Int64, c: Int64, d: Int64, e: Int64, f: Int64, cell: Cell): Int64 {
    collect()
    return a + b + c + d + e + f + cell.value
}

main(): Int64 {
    if (readAfterCollection(1, 2, 3, 4, 5, 6, Cell(80)) != 101) {
        throw Exception()
    }
    println(true)
    return 0
}
