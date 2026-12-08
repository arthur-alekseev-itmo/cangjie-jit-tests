open class Base {
    let value = 17
    init() {
        println(5)
    }
}

class Child <: Base {
    init() {
        println(9)
    }
}

main(): Int64 {
    let child = Child()
    println(child.value)
    return 0
}
