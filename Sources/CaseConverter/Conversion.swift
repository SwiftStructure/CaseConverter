/// A case conversion utility that transforms strings between various naming conventions.
///
/// # Examples
/// ```swift
/// let input = "hello_world example"
/// // preferred style
/// input.convert(to: .upperCamel) // "HelloWorldExample"
/// // alternative style
/// ConversionCase.kebab.convert(input) // "hello-world-example"
/// ```
///
/// Conventions supported:
/// - kebab-case (hyphen-separated lowercase)
/// - lowerCamelCase (first word lowercase, subsequent capitalized)
/// - SHOUTY-KEBAB-CASE (hyphen-separated uppercase)
/// - SHOUTY_SNAKE_CASE (underscore-separated uppercase)
/// - snake_case (underscore-separated lowercase)
/// - Title Case (space-separated capitalized)
/// - Train-Case (hyphen-separated capitalized)
/// - UpperCamelCase/PascalCase (all words capitalized)
@frozen
public enum ConversionCase: String {
    /// kebab-case
    case kebab
    /// lowerCamelCase
    case lowerCamel
    /// SHOUTY-KEBAB-CASE
    case shoutyKebab
    /// SHOUTY_SNAKE_CASE
    case shoutySnake
    /// snake_case
    case snake
    /// Title Case
    case title
    /// Train-Case
    case train
    /// UpperCamelCase
    case upperCamel

    /// Converts the `Substring` to the specified naming convention.
    @inlinable
    @inline(__always)
    public func convert(_ value: Substring) -> String {
        switch self {
        case .kebab: Kebab.convert(value)
        case .lowerCamel: LowerCamel.convert(value)
        case .shoutyKebab: ShoutyKebab.convert(value)
        case .shoutySnake: ShoutySnake.convert(value)
        case .snake: Snake.convert(value)
        case .title: Title.convert(value)
        case .train: Train.convert(value)
        case .upperCamel: UpperCamel.convert(value)
        }
    }

    /// Converts the `String` to the specified naming convention.
    @inlinable
    @inline(__always)
    public func convert(_ value: String) -> String {
        convert(value[...])
    }
}
/// A type that can be converted between various naming conventions.
///
/// # Examples
/// ```swift
/// let input = "hello_world example"
/// input.convert(to: .upperCamel) // "HelloWorldExample"
/// input.convert(to: .kebab) // "hello-world-example"
/// ```
public protocol CaseConvertible {
    /// Converts the content to the specified naming convention.
    ///
    /// - Parameter to: The target casing format from ``ConversionCase``.
    /// - Returns: A new string formatted according to the specified case.
    ///
    /// # Examples
    /// ```swift
    /// let input = "hello_world example"
    /// input.convert(to: .upperCamel) // "HelloWorldExample"
    /// input.convert(to: .kebab) // "hello-world-example"
    /// ```
    func convert(to: ConversionCase) -> String
}

extension String: CaseConvertible {
    @inlinable
    public func convert(to: ConversionCase) -> String {
        to.convert(self)
    }
}

extension Substring: CaseConvertible {
    @inlinable
    public func convert(to: ConversionCase) -> String {
        to.convert(self)
    }
}

fileprivate enum Mode {
    case boundary, lowercase, uppercase
}

private func split(_ char: Character) -> Bool {
    !(char.isLetter || char.isNumber)
}

/// - Seealso: [hack](https://docs.rs/heck/latest/heck/index.html)
func transform(
    _ value: Substring,
    word transform: (inout String, Substring) -> Void,
    boundary: (inout String) -> Void
) -> String {
    func peek(_ word: Substring, _ index: Substring.Index) -> (Substring.Index, Character)? {
        // NOTE: `limitedBy` has no effect
        // guard let next = word.index(index, offsetBy: 1, limitedBy: word.endIndex) else {
        //     return nil
        // }
        let next = word.index(after: index)
        if next >= word.endIndex {
            return nil
        }
        return (next, word[next])
    }

    var firstWord = true
    var result = ""
    for word in value.split(whereSeparator: split(_:)) {
        var mode = Mode.boundary
        var index = word.startIndex
        var initial = index
        for char in word {
            if let (nextIndex, next) = peek(word, index) {
                let nextMode = if char.isLowercase {
                    Mode.lowercase
                } else if char.isUppercase {
                    Mode.uppercase
                } else { mode }

                if nextMode == .lowercase && next.isUppercase {
                    if !firstWord {
                        boundary(&result)
                    }
                    transform(&result, word[initial..<nextIndex])
                    firstWord = false
                    initial = nextIndex
                    mode = .boundary
                } else if mode == .uppercase && char.isUppercase && next.isLowercase {
                    if firstWord {
                        firstWord = false
                    } else {
                        boundary(&result)
                    }
                    transform(&result, word[initial..<index])
                    initial = index
                    mode = .boundary
                } else {
                    mode = nextMode
                }
            } else {
                if firstWord {
                    firstWord = false
                } else {
                    boundary(&result)
                }
                transform(&result, word[initial...])
                break
            }
            index = word.index(after: index)
        }
    }
    return result
}

func lowercase(_ value: inout String, _ word: Substring) {
    let last = word.index(before: word.endIndex)
    if _slowPath(last < word.endIndex && word[last] == "Σ") {
        value.append(word[..<last].lowercased())
        value.append("ς")
    } else {
        value.append(word.lowercased())
    }
}

func uppercase(_ value: inout String, _ word: Substring) {
    value.append(word.uppercased())
}

func capitalize(_ value: inout String, _ word: Substring) {
    var i = word.startIndex
    if _slowPath(i >= word.endIndex) {
        return
    }
    value.append(word[i].uppercased())
    i = word.index(after: i)
    if i < word.endIndex {
        // value.append(word[i...].lowercased())
        lowercase(&value, word[i...])
    }
}
