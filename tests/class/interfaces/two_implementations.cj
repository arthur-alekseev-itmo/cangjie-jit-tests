interface Provider {
    func value(): Int64
}

class Left <: Provider {
    public func value(): Int64 {
        return 13
    }
}

class Right <: Provider {
    public func value(): Int64 {
        return 28
    }
}

func read(provider: Provider): Int64 {
    return provider.value()
}

main(): Int64 {
    println(read(Left()))
    println(read(Right()))
    println(read(Left()))
    return 0
}
