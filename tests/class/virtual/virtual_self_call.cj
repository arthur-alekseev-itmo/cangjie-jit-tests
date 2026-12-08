open class Base {
    public open func value(): Int64 {
        return 3
    }
    func twice(): Int64 {
        return value() * 2
    }
}

class Child <: Base {
    public override func value(): Int64 {
        return 19
    }
}

main(): Int64 {
    println(Base().twice())
    println(Child().twice())
    return 0
}
