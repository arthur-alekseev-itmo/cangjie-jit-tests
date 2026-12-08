open class Base {
}

class Child <: Base {
    let value = 37
}

func childValue(value: Base): Int64 {
    match (value as Child) {
        case Some(child) => child.value
        case None => -1
    }
}

main(): Int64 {
    println(childValue(Child()))
    println(childValue(Base()))
    return 0
}
