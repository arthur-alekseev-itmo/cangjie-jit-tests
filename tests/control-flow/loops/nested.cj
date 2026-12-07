func visit(rows: Int64, columns: Int64): Int64 {
    var row: Int64 = 0
    var trace: Int64 = 0
    while (row < rows) {
        row += 1
        var column: Int64 = 0
        while (column < columns) {
            column += 1
            if (column == row) {
                continue
            }
            if (column == 4) {
                break
            }
            trace = trace * 100 + row * 10 + column
        }
    }
    return trace
}

main(): Int64 {
    println(visit(0, 5))
    println(visit(3, 0))
    println(visit(3, 5))
    return 0
}
