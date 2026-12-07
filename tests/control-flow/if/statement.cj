func classify(n: Int64): Int64 {
    var result: Int64 = 0
    if (n > 0) {
        result = 1
    }
    if (n % 2 == 0) {
        result += 10
    } else {
        result += 20
    }
    return result
}

main(): Int64 {
    println(classify(-2))
    println(classify(-1))
    println(classify(0))
    println(classify(1))
    println(classify(2))
    return 0
}
