interface Provider {
    func value(): Int64
}

class Success <: Provider {
    public func value(): Int64 {
        return 53
    }
}

class Failure <: Provider {
    public func value(): Int64 {
        throw Exception("interface call")
    }
}

func read(provider: Provider): Int64 {
    try {
        return provider.value()
    } catch (_: Exception) {
        return -7
    }
}

main(): Int64 {
    println(read(Success()))
    println(read(Failure()))
    return 0
}
