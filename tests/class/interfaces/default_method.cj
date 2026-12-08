interface Provider {
    func value(): Int64 {
        return 26
    }
}

class Implementation <: Provider {
}

func read(provider: Provider): Int64 {
    return provider.value()
}

main(): Int64 {
    println(read(Implementation()))
    return 0
}
