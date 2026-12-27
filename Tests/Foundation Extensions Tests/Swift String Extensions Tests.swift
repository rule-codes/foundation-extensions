import Testing

@testable import Foundation_Extensions

enum `Swift String Extensions Tests` {}

extension `Swift String Extensions Tests` {
    @Suite
    struct `Swift String Extensions` {

        @Test
        func `trimmed drops surrounding whitespace and newlines`() {
            #expect("  call \n".trimmed == "call")
            #expect(String.trimmed("\t\n ").isEmpty)
            #expect("a b".trimmed == "a b")
            #expect("".trimmed.isEmpty)
            #expect("\u{00A0}\u{2028}call\u{0085}".trimmed == "call")
        }
    }
}
