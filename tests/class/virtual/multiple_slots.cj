open class Base {
    public open func first(): Int64 {
        return 2
    }
    public open func second(): Int64 {
        return 5
    }
}

class Child <: Base {
    public override func second(): Int64 {
        return 23
    }
}

func read(base: Base): Int64 {
    return base.first() * 100 + base.second()
}

main(): Int64 {
    println(read(Base()))
    println(read(Child()))
    return 0
}
