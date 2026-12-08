interface Provider {
    func value(): Int64
}

class Left <: Provider {
    public func value(): Int64 {
        return 8
    }
}

class Right <: Provider {
    public func value(): Int64 {
        return 31
    }
}

class Holder {
    var provider: Provider = Left()
    func read(): Int64 {
        return provider.value()
    }
}

main(): Int64 {
    let holder = Holder()
    println(holder.read())
    holder.provider = Right()
    println(holder.read())
    return 0
}
