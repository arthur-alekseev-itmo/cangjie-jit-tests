open class Base {
    let base: Int64
    init(base: Int64) {
        this.base = base
    }
}

class Child <: Base {
    let extra: Int64
    init(value: Int64) {
        super(value * 2)
        extra = value + 1
    }
}

main(): Int64 {
    let child = Child(9)
    println(child.base)
    println(child.extra)
    return 0
}
