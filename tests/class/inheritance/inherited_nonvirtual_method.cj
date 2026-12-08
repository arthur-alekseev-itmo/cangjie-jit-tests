open class Base {
    let value = 21
    func read(): Int64 {
        return value + 1
    }
}

class Child <: Base {
    let extra = 8
}

main(): Int64 {
    let child = Child()
    println(child.read() + child.extra)
    return 0
}
