open class Base {
    public open func value(): Int64 {
        return 11
    }
}

class Child <: Base {
    public override func value(): Int64 {
        return super.value() + 7
    }
}

func read(base: Base): Int64 {
    return base.value()
}

main(): Int64 {
    println(read(Child()))
    return 0
}
