interface Provider {
    func value(): Int64
}

open class Base <: Provider {
    public open func value(): Int64 {
        return 4
    }
}

class Child <: Base {
    public override func value(): Int64 {
        return 21
    }
}

func read(provider: Provider): Int64 {
    return provider.value()
}

main(): Int64 {
    println(read(Base()))
    println(read(Child()))
    return 0
}
