open class Base {
    let first: Int8 = -3
}

open class Middle <: Base {
    let second: Int64 = 4294967297
}

class Leaf <: Middle {
    let third = true
}

main(): Int64 {
    let leaf = Leaf()
    println(leaf.first)
    println(leaf.second)
    println(leaf.third)
    return 0
}
