open class Base {
    var value = 2
}

class Child <: Base {
    let extra = 16
}

func change(base: Base) {
    base.value = 29
}

main(): Int64 {
    let child = Child()
    change(child)
    println(child.value + child.extra)
    return 0
}
