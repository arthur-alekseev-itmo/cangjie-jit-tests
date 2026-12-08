open class Base {
}

class Left <: Base {
}

class Right <: Base {
}

func isLeft(value: Base): Bool {
    return value is Left
}

main(): Int64 {
    println(isLeft(Left()))
    println(isLeft(Right()))
    println(isLeft(Base()))
    return 0
}
