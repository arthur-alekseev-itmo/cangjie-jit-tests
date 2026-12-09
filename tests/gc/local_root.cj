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
    Cell(var value: Int64) {
    }
}

func churn(): Int64 {
    var sum = 0
    for (i in 0..256) {
        sum += Cell(i).value
    }
    return sum
}

main(): Int64 {
    let cell = Cell(41)
    collect()
    if (cell.value != 41) {
        throw Exception()
    }
    cell.value = 83
    collect()
    if (churn() != 32640 || cell.value != 83) {
        throw Exception()
    }
    println(true)
    return 0
}
