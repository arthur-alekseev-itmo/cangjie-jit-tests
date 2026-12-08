interface Provider {
    func value(): Int64
    func twice(): Int64 {
        return value() * 2
    }
}

class Implementation <: Provider {
    public func value(): Int64 {
        return 17
    }
}

func read(provider: Provider): Int64 {
    return provider.twice()
}

main(): Int64 {
    println(read(Implementation()))
    return 0
}
