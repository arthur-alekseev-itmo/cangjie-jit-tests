class Vault {
    private var amount = 8
    func deposit(value: Int64) {
        amount += value
    }
    func balance(): Int64 {
        return amount
    }
}

main(): Int64 {
    let vault = Vault()
    vault.deposit(13)
    println(vault.balance())
    return 0
}
