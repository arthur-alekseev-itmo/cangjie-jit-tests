interface Provider {
    func value(): Int64
}

class Left <: Provider {
    public func value(): Int64 {
        return 9
    }
}

class Right <: Provider {
    public func value(): Int64 {
        return 34
    }
}

func select(useLeft: Bool): Provider {
    if (useLeft) {
        return Left()
    }
    return Right()
}

main(): Int64 {
    println(select(false).value())
    println(select(true).value())
    return 0
}
