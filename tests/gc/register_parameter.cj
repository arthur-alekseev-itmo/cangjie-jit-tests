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

func readAfterCollection(cell: Cell): Int64 {
    collect()
    return cell.value
}

main(): Int64 {
    if (readAfterCollection(Cell(57)) != 57) {
        throw Exception()
    }
    println(true)
    return 0
}
