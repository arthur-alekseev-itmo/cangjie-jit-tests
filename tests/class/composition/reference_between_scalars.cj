class Cell {
    var value = 13
}

class Record {
    var flag = true
    let cell = Cell()
    var count: Int64 = 41
}

main(): Int64 {
    let record = Record()
    record.flag = false
    record.count += 1
    println(record.flag)
    println(record.cell.value)
    println(record.count)
    return 0
}
