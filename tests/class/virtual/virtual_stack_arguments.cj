open class Base {
    public open func value(a: Int64, b: Int64, c: Int64, d: Int64, e: Int64, f: Int64): Int64 {
        return a - f
    }
}

class Child <: Base {
    public override func value(a: Int64, b: Int64, c: Int64, d: Int64, e: Int64, f: Int64): Int64 {
        return a + 2 * b + 3 * c + 4 * d + 5 * e + 6 * f
    }
}

func read(base: Base): Int64 {
    return base.value(1, 2, 3, 4, 5, 6)
}

main(): Int64 {
    println(read(Base()))
    println(read(Child()))
    return 0
}
