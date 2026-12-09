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
    let value = 64
}

func collectAndThrow(): Unit {
    collect()
    throw IllegalStateException()
}

main(): Int64 {
    let cell = Cell()
    try {
        collectAndThrow()
    } catch (_: IllegalStateException) {
        if (cell.value != 64) {
            throw Exception()
        }
        println(true)
        return 0
    }
    throw Exception()
}
