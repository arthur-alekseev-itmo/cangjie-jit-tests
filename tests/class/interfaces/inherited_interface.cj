interface Base {
    func first(): Int64
}

interface Derived <: Base {
    func second(): Int64
}

class Implementation <: Derived {
    public func first(): Int64 {
        return 7
    }
    public func second(): Int64 {
        return 13
    }
}

func read(value: Derived): Int64 {
    return value.first() * 10 + value.second()
}

main(): Int64 {
    println(read(Implementation()))
    return 0
}
