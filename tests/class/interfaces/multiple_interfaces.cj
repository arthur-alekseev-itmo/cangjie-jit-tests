interface Left {
    func left(): Int64
}

interface Right {
    func right(): Int64
}

class Both <: Left & Right {
    public func left(): Int64 {
        return 11
    }
    public func right(): Int64 {
        return 24
    }
}

func read(left: Left, right: Right): Int64 {
    return left.left() * 100 + right.right()
}

main(): Int64 {
    let both = Both()
    println(read(both, both))
    return 0
}
