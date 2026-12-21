#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    #if os(macOS)
        extension Allocations {
            static let highlighted: String = "a [b] c"
            static let emphasized: String = "rule codes"
            static let emphasis: [Range<String.Index>] = {
                let text = "rule codes"
                return [text.startIndex..<text.index(text.startIndex, offsetBy: 4)]
            }()

            // CEILING: A ceiling, not a count: Foundation's AttributedString(_:) with one attribute set on a range makes 9
            //   allocations on its own; this call makes no other.
            @Test
            func `Foundation.AttributedString.init(_:emphasizing:) makes no allocation beyond Foundation's`() {
                Self.record("Foundation.AttributedString.init(_:emphasizing:)", expected: 100) {
                    Benchmark.consume(AttributedString(Self.emphasized, emphasizing: Self.emphasis))
                }
            }

            // CEILING: A ceiling, not a count: Foundation's AttributedString(_:) with one attribute set on a range makes 9
            //   allocations on its own; this call makes no other.
            @Test
            func `Foundation.AttributedString.init(highlighting:open:close:) makes no allocation beyond Foundation's`() {
                Self.record("Foundation.AttributedString.init(highlighting:open:close:)", expected: 100) {
                    Benchmark.consume(AttributedString(highlighting: Self.highlighted, open: "[", close: "]"))
                }
            }
        }
    #endif
#endif
