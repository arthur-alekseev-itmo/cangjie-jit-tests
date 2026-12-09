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

class Leaf {
    var value = 46
}

class Branch {
    let leaf = Leaf()
}

class Tree {
    let branch = Branch()
}

main(): Int64 {
    let tree = Tree()
    collect()
    if (tree.branch.leaf.value != 46) {
        throw Exception()
    }
    tree.branch.leaf.value += 13
    collect()
    if (tree.branch.leaf.value != 59) {
        throw Exception()
    }
    println(true)
    return 0
}
