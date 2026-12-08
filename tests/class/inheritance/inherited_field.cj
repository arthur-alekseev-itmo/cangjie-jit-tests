open class Base {
    var value = 10
}

class Child <: Base {
    let extra = 7
}

main(): Int64 {
    let child = Child()
    child.value += 4
    println(child.value + child.extra)
    return 0
}
