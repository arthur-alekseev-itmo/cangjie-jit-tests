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
    let first = Cell(11)
    let second = Cell(22)
    let third = Cell(33)
    let fourth = Cell(44)
    let fifth = Cell(55)
    let sixth = Cell(66)
    let seventh = Cell(77)
    let eighth = Cell(88)
    collect()
    if (first.value != 11 || second.value != 22 || third.value != 33 || fourth.value != 44 ||
        fifth.value != 55 || sixth.value != 66 || seventh.value != 77 || eighth.value != 88) {
        throw Exception()
    }
    println(true)
    return 0
}
