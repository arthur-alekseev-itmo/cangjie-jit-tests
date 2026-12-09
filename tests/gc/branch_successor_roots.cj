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

func readAfterBranch(takeFirst: Bool): Int64 {
    let first = Cell(17)
    let second = Cell(93)
    collect()
    if (takeFirst) {
        return first.value
    }
    return second.value
}

main(): Int64 {
    let first = readAfterBranch(true)
    let second = readAfterBranch(false)
    if (first != 17 || second != 93) {
        throw Exception()
    }
    println(true)
    return 0
}
