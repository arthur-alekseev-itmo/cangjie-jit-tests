import std.runtime.{gc, getGCCount}

func collect(): Unit {
    let before = getGCCount()
    gc(heavy: true)
    for (_ in 0..100_000_000) {
        if (getGCCount() > before) {
            return
        }
    }
    throw TimeoutException()
}

class Counter {
    var value = 32

    func increment(): Int64 {
        collect()
        this.value += 9
        return this.value
    }
}

main(): Int64 {
    if (Counter().increment() != 41) {
        throw Exception()
    }
    println(true)
    return 0
}
