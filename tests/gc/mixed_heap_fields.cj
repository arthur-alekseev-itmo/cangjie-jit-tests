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
    let tag: UInt8 = 5
    let first = Cell(17)
    let serial: Int64 = 123456789
    let second = Cell(91)
    let active = true
}

main(): Int64 {
    let holder = Holder()
    collect()
    if (holder.first.value != 17 || holder.second.value != 91) {
        throw Exception()
    }
    if (holder.tag != 5 || holder.serial != 123456789 || !holder.active) {
        throw Exception()
    }
    println(true)
    return 0
}
