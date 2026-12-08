class Counter {
    var value = 3
}

main(): Int64 {
    let first = Counter()
    let second = Counter()
    first.value = 12
    println(first.value)
    println(second.value)
    return 0
}
