#if os(macOS) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the `Foundation.AttributedString` initializers, which exist on Apple's platforms only.
    extension Allocations {
        static let highlighted: String = "a [b] c"
        static let emphasized: String = "rule codes"
        static let emphasis: [Range<String.Index>] = {
            let text = "rule codes"
            return [text.startIndex..<text.index(text.startIndex, offsetBy: 4)]
        }()

        /// A ceiling, not a count: Foundation's AttributedString(_:) with one attribute set on a range makes 9
        /// allocations on its own; this call makes no other.
        @Test
        func `Foundation.AttributedString.init(_:emphasizing:) makes no allocation beyond Foundation's`() {
            Self.record("Foundation.AttributedString.init(_:emphasizing:)", expected: 100) {
                Benchmark.consume(AttributedString(Self.emphasized, emphasizing: Self.emphasis))
            }
        }

        /// A ceiling, not a count: Foundation's AttributedString(_:) with one attribute set on a range makes 9
        /// allocations on its own; this call makes no other.
        @Test
        func `Foundation.AttributedString.init(highlighting:open:close:) makes no allocation beyond Foundation's`() {
            Self.record("Foundation.AttributedString.init(highlighting:open:close:)", expected: 100) {
                Benchmark.consume(AttributedString(highlighting: Self.highlighted, open: "[", close: "]"))
            }
        }
    }
#endif
