open class Base {
    public open func value(): Int64 {
        return 47
    }
}

class Child <: Base {
    public override func value(): Int64 {
        throw Exception("virtual call")
    }
}

func read(base: Base): Int64 {
    try {
        return base.value()
    } catch (_: Exception) {
        return -1
    }
}

main(): Int64 {
    println(read(Base()))
    println(read(Child()))
    return 0
}
