abstract class Shape {
    public func area(): Int64
}

class Square <: Shape {
    let side = 6
    public func area(): Int64 {
        return side * side
    }
}

func read(shape: Shape): Int64 {
    return shape.area()
}

main(): Int64 {
    println(read(Square()))
    return 0
}
