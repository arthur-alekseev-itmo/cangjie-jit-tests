class Encoder {
    func encode(value: Int64): Int64 {
        return value * 10
    }
    func encode(left: Int64, right: Int64): Int64 {
        return left * 100 + right
    }
}

main(): Int64 {
    let encoder = Encoder()
    println(encoder.encode(7))
    println(encoder.encode(4, 9))
    return 0
}
