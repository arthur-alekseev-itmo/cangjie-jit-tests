func magnitude(n: Int64): Int64 {
    var branch: Int64 = 0
    let value = if (n < 0) {
        branch += 1
        -n
    } else {
        branch += 2
        n
    }
    return value * 10 + branch
}

main(): Int64 {
    println(magnitude(-7))
    println(magnitude(0))
    println(magnitude(7))
    return 0
}
