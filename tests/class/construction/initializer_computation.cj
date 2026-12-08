class Rectangle {
    let area: Int64
    init(width: Int64, height: Int64) {
        area = width * height
    }
}

main(): Int64 {
    println(Rectangle(6, 9).area)
    println(Rectangle(3, 5).area)
    return 0
}
