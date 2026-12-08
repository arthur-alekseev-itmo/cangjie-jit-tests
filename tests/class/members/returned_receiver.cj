class Counter {
    var count = 0
    func increment(): Counter {
        count += 1
        return this
    }
}

main(): Int64 {
    let counter = Counter()
    let returned = counter.increment().increment()
    returned.count += 10
    println(counter.count)
    return 0
}
