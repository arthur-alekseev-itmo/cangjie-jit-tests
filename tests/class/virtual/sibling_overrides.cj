open class Base {
    public open func value(): Int64 {
        return 0
    }
}

class Left <: Base {
    public override func value(): Int64 {
        return 13
    }
}

class Right <: Base {
    public override func value(): Int64 {
        return 29
    }
}

func read(base: Base): Int64 {
    return base.value()
}

main(): Int64 {
    println(read(Left()))
    println(read(Right()))
    println(read(Left()))
    return 0
}
