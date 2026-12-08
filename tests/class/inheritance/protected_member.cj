open class Base {
    protected let value = 7
}

class Child <: Base {
    func doubled(): Int64 {
        return value * 2
    }
}

main(): Int64 {
    println(Child().doubled())
    return 0
}
