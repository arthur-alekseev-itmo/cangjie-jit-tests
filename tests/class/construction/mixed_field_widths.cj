class Record {
    let flag: Bool
    let small: Int8
    let large: Int64
    init(flag: Bool, small: Int8, large: Int64) {
        this.flag = flag
        this.small = small
        this.large = large
    }
}

main(): Int64 {
    let record = Record(true, -7, 4294967297)
    println(record.flag)
    println(record.small)
    println(record.large)
    return 0
}
