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

class Holder {
    var cell = Cell(11)
}

func replace(holder: Holder): Unit {
    holder.cell = Cell(82)
}

main(): Int64 {
    let holder = Holder()
    collect()
    if (holder.cell.value != 11) {
        throw Exception()
    }
    replace(holder)
    collect()
    if (holder.cell.value != 82) {
        throw Exception()
    }
    println(true)
    return 0
}
