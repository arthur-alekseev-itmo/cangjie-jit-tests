class Point {
    Point(let x: Int64, var y: Int64) {
    }
}

main(): Int64 {
    let point = Point(5, 6)
    point.y = 8
    println(point.x * 10 + point.y)
    return 0
}
