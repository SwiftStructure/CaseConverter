import Testing
import CaseConverter

struct ConversionTests {
    func run(
        _ item: ConversionCase,
        _ given: String,
        _ expected: String,
        _ location: SourceLocation = #_sourceLocation
    ) {
        let result = item.convert(given)
        #expect(result == expected, sourceLocation: location)
    }

    @Test
    func document() {
        let input = "hello_world example"
        let upperCamel = input.convert(to: .upperCamel)
        #expect(upperCamel == "HelloWorldExample")
        let kebab = ConversionCase.kebab.convert(input)
        #expect(kebab == "hello-world-example")
    }

    @Test
    func kebabCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.kebab, given, expected, location)
        }
        check("CamelCase", to: "camel-case")
        check("This is Human case.", to: "this-is-human-case")
        check("MixedUP CamelCase, with some Spaces", to: "mixed-up-camel-case-with-some-spaces")
        check("mixed_up_ snake_case with some _spaces", to: "mixed-up-snake-case-with-some-spaces")
        check("kebab-case", to: "kebab-case")
        check("SHOUTY_SNAKE_CASE", to: "shouty-snake-case")
        check("snake_case", to: "snake-case")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "this-contains-all-kinds-of-word-boundaries")
        check("XΣXΣ baﬄe", to: "xσxς-baﬄe")
        check("XMLHttpRequest", to: "xml-http-request")
        check("لِنَذْهَبْ إِلَى السِّيْنَمَا", to: "لِنَذْهَبْ-إِلَى-السِّيْنَمَا")
        // Japanese and Chinese do not have word separation.
        check("ファイルを読み込み", to: "ファイルを読み込み")
        check("祝你一天过得愉快", to: "祝你一天过得愉快")
    }

    @Test
    func lowerCamelCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.lowerCamel, given, expected, location)
        }
        check("CamelCase", to: "camelCase")
        check("This is Human case.", to: "thisIsHumanCase")
        check("MixedUP CamelCase, with some Spaces", to: "mixedUpCamelCaseWithSomeSpaces")
        check("mixed_up_ snake_case with some _spaces", to: "mixedUpSnakeCaseWithSomeSpaces")
        check("kebab-case", to: "kebabCase")
        check("SHOUTY_SNAKE_CASE", to: "shoutySnakeCase")
        check("snake_case", to: "snakeCase")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "thisContainsAllKindsOfWordBoundaries")
        check("XΣXΣ baﬄe", to: "xσxςBaﬄe")
        check("XMLHttpRequest", to: "xmlHttpRequest")
    }

    @Test
    func shoutyKebabCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.shoutyKebab, given, expected, location)
        }
        check("CamelCase", to: "CAMEL-CASE")
        check("This is Human case.", to: "THIS-IS-HUMAN-CASE")
        check("MixedUP CamelCase, with some Spaces", to: "MIXED-UP-CAMEL-CASE-WITH-SOME-SPACES")
        check("mixed_up_ snake_case with some _spaces", to: "MIXED-UP-SNAKE-CASE-WITH-SOME-SPACES")
        check("kebab-case", to: "KEBAB-CASE")
        check("SHOUTY_SNAKE_CASE", to: "SHOUTY-SNAKE-CASE")
        check("snake_case", to: "SNAKE-CASE")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "THIS-CONTAINS-ALL-KINDS-OF-WORD-BOUNDARIES")
        check("XΣXΣ baﬄe", to: "XΣXΣ-BAFFLE")
        check("XMLHttpRequest", to: "XML-HTTP-REQUEST")
        check("SHOUTY-KEBAB-CASE", to: "SHOUTY-KEBAB-CASE")
    }

    @Test
    func shoutySnakeCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.shoutySnake, given, expected, location)
        }
        check("CamelCase", to: "CAMEL_CASE")
        check("This is Human case.", to: "THIS_IS_HUMAN_CASE")
        check("MixedUP CamelCase, with some Spaces", to: "MIXED_UP_CAMEL_CASE_WITH_SOME_SPACES")
        check("mixed_up_ snake_case with some _spaces", to: "MIXED_UP_SNAKE_CASE_WITH_SOME_SPACES")
        check("kebab-case", to: "KEBAB_CASE")
        check("SHOUTY_SNAKE_CASE", to: "SHOUTY_SNAKE_CASE")
        check("snake_case", to: "SNAKE_CASE")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "THIS_CONTAINS_ALL_KINDS_OF_WORD_BOUNDARIES")
        check("XΣXΣ baﬄe", to: "XΣXΣ_BAFFLE")
        check("XMLHttpRequest", to: "XML_HTTP_REQUEST")
    }

    @Test
    func snakeCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.snake, given, expected, location)
        }
        check("CamelCase", to: "camel_case")
        check("This is Human case.", to: "this_is_human_case")
        check("MixedUP CamelCase, with some Spaces", to: "mixed_up_camel_case_with_some_spaces")
        check("mixed_up_ snake_case with some _spaces", to: "mixed_up_snake_case_with_some_spaces")
        check("kebab-case", to: "kebab_case")
        check("SHOUTY_SNAKE_CASE", to: "shouty_snake_case")
        check("snake_case", to: "snake_case")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "this_contains_all_kinds_of_word_boundaries")
        check("XΣXΣ baﬄe", to: "xσxς_baﬄe")
        check("XMLHttpRequest", to: "xml_http_request")
        check("FIELD_NAME11", to: "field_name11")
        check("99BOTTLES", to: "99bottles")
        check("FieldNamE11", to: "field_nam_e11")
        check("abc123def456", to: "abc123def456")
        check("abc123DEF456", to: "abc123_def456")
        check("abc123Def456", to: "abc123_def456")
        check("abc123DEf456", to: "abc123_d_ef456")
        check("ABC123def456", to: "abc123def456")
        check("ABC123DEF456", to: "abc123def456")
        check("ABC123Def456", to: "abc123_def456")
        check("ABC123DEf456", to: "abc123d_ef456")
        check("ABC123dEEf456FOO", to: "abc123d_e_ef456_foo")
        check("abcDEF", to: "abc_def")
        check("ABcDE", to: "a_bc_de")
    }

    @Test
    func titleCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.title, given, expected, location)
        }
        check("CamelCase", to: "Camel Case")
        check("This is Human case.", to: "This Is Human Case")
        check("MixedUP CamelCase, with some Spaces", to: "Mixed Up Camel Case With Some Spaces")
        check("mixed_up_ snake_case with some _spaces", to: "Mixed Up Snake Case With Some Spaces")
        check("kebab-case", to: "Kebab Case")
        check("SHOUTY_SNAKE_CASE", to: "Shouty Snake Case")
        check("snake_case", to: "Snake Case")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "This Contains All Kinds Of Word Boundaries")
        check("XΣXΣ baﬄe", to: "Xσxς Baﬄe")
        check("XMLHttpRequest", to: "Xml Http Request")
    }

    @Test
    func trainCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.train, given, expected, location)
        }
        check("CamelCase", to: "Camel-Case")
        check("This is Human case.", to: "This-Is-Human-Case")
        check("MixedUP CamelCase, with some Spaces", to: "Mixed-Up-Camel-Case-With-Some-Spaces")
        check("mixed_up_ snake_case with some _spaces", to: "Mixed-Up-Snake-Case-With-Some-Spaces")
        check("kebab-case", to: "Kebab-Case")
        check("SHOUTY_SNAKE_CASE", to: "Shouty-Snake-Case")
        check("snake_case", to: "Snake-Case")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "This-Contains-All-Kinds-Of-Word-Boundaries")
        check("XΣXΣ baﬄe", to: "Xσxς-Baﬄe")
        check("XMLHttpRequest", to: "Xml-Http-Request")
        check("XMLHttpRequest", to: "Xml-Http-Request")
        check("FIELD_NAME11", to: "Field-Name11")
        check("99BOTTLES", to: "99bottles")
        check("FieldNamE11", to: "Field-Nam-E11")
        check("abc123def456", to: "Abc123def456")
        check("abc123DEF456", to: "Abc123-Def456")
        check("abc123Def456", to: "Abc123-Def456")
        check("abc123DEf456", to: "Abc123-D-Ef456")
        check("ABC123def456", to: "Abc123def456")
        check("ABC123DEF456", to: "Abc123def456")
        check("ABC123Def456", to: "Abc123-Def456")
        check("ABC123DEf456", to: "Abc123d-Ef456")
        check("ABC123dEEf456FOO", to: "Abc123d-E-Ef456-Foo")
        check("abcDEF", to: "Abc-Def")
        check("ABcDE", to: "A-Bc-De")
    }

    @Test
    func upperCamelCase() {
        func check(_ given: String, to expected: String, location: SourceLocation = #_sourceLocation) {
            run(.upperCamel, given, expected, location)
        }
        check("CamelCase", to: "CamelCase")
        check("This is Human case.", to: "ThisIsHumanCase")
        check("MixedUP CamelCase, with some Spaces", to: "MixedUpCamelCaseWithSomeSpaces")
        check("mixed_up_ snake_case with some _spaces", to: "MixedUpSnakeCaseWithSomeSpaces")
        check("kebab-case", to: "KebabCase")
        check("SHOUTY_SNAKE_CASE", to: "ShoutySnakeCase")
        check("snake_case", to: "SnakeCase")
        check("this-contains_ ALLKinds OfWord_Boundaries", to: "ThisContainsAllKindsOfWordBoundaries")
        check("XΣXΣ baﬄe", to: "XσxςBaﬄe")
        check("XMLHttpRequest", to: "XmlHttpRequest")
    }
}
