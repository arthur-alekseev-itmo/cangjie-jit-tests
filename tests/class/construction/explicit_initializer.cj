class Point {
    let x: Int64
    let y: Int64
    init(x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }
}

main(): Int64 {
    let point = Point(4, 9)
    println(point.x * 10 + point.y)
    return 0
}
