open class Base {
    public open func value(): Int64 {
        return 10
    }
}

class Child <: Base {
    public override func value(): Int64 {
        return 20
    }
}

func read(base: Base): Int64 {
    return base.value()
}

main(): Int64 {
    println(read(Base()))
    println(read(Child()))
    return 0
}
