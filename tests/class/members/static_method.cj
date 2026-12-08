class Factory {
    let value: Int64
    init(value: Int64) {
        this.value = value
    }
    static func doubled(value: Int64): Factory {
        return Factory(value * 2)
    }
}

main(): Int64 {
    let result = Factory.doubled(12)
    println(result.value)
    return 0
}
