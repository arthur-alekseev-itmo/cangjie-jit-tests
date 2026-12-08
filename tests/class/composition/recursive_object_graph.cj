class Node {
    let value: Int64
    var next: Option<Node> = None
    init(value: Int64) {
        this.value = value
    }
}

func sum(node: Node): Int64 {
    match (node.next) {
        case Some(next) => node.value + sum(next)
        case None => node.value
    }
}

main(): Int64 {
    let first = Node(5)
    first.next = Some(Node(12))
    println(sum(first))
    return 0
}
