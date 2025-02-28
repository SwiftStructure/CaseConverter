@usableFromInline
struct Kebab {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: lowercase(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append("-")
    }
}

@usableFromInline
struct LowerCamel {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        var first = true

        func word(_ value: inout String, _ word: Substring) {
            if first {
                first = false
                lowercase(&value, word)
            } else {
                capitalize(&value, word)
            }
        }

        return transform(value, word: word, boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {}
}

@usableFromInline
struct UpperCamel {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: capitalize(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {}
}

@usableFromInline
struct ShoutyKebab {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: uppercase(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append("-")
    }
}

@usableFromInline
struct ShoutySnake {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: uppercase(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append("_")
    }
}

@usableFromInline
struct Snake {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: lowercase(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append("_")
    }
}

@usableFromInline
struct Title {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: capitalize(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append(" ")
    }
}

@usableFromInline
struct Train {
    @usableFromInline
    static func convert(_ value: Substring) -> String {
        transform(value, word: capitalize(_:_:), boundary: boundary(_:))
    }

    private static func boundary(_ value: inout String) {
        value.append("-")
    }
}
