open class Base {
    public open func value(): Int64 {
        return 3
    }
}

open class Middle <: Base {
    public open override func value(): Int64 {
        return 17
    }
}

class Leaf <: Middle {
}

func read(base: Base): Int64 {
    return base.value()
}

main(): Int64 {
    println(read(Base()))
    println(read(Leaf()))
    return 0
}
