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
    var value = 28
}

class Holder {
    Holder(let cell: Cell) {
    }
}

class Pair {
    Pair(let left: Holder, let right: Holder) {
    }
}

func makePair(): Pair {
    let shared = Cell()
    return Pair(Holder(shared), Holder(shared))
}

main(): Int64 {
    let pair = makePair()
    collect()
    if (pair.left.cell.value != 28 || pair.right.cell.value != 28) {
        throw Exception()
    }
    pair.left.cell.value = 67
    if (pair.right.cell.value != 67) {
        throw Exception()
    }
    println(true)
    return 0
}
