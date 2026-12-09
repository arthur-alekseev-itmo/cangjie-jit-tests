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

func readFrames(depth: Int64): Int64 {
    if (depth == 0) {
        collect()
        return 0
    }
    let cell = Cell(depth * 13)
    let inner = readFrames(depth - 1)
    if (cell.value != depth * 13) {
        throw Exception()
    }
    return inner + cell.value
}

main(): Int64 {
    if (readFrames(8) != 468) {
        throw Exception()
    }
    println(true)
    return 0
}
