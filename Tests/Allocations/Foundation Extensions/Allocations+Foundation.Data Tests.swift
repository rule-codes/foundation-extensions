#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the mutating `Foundation.Data` extensions: each appends to an empty value, whose few bytes
    /// fit in the value itself.
    extension Allocations {
        static let text: String = "rule"

        @Test
        func `Foundation.Data.append(_:) makes no allocation`() {
            Self.record("Foundation.Data.append(_:)", expected: 0) {
                var data = Data()
                data.append(Self.text)
                Benchmark.consume(data)
            }
        }

        @Test
        func `Foundation.Data.append(_:encoding:) makes no allocation`() {
            Self.record("Foundation.Data.append(_:encoding:)", expected: 0) {
                var data = Data()
                do throws(CocoaError) {
                    try data.append(Self.text, encoding: .utf8)
                } catch {
                }
                Benchmark.consume(data)
            }
        }
    }
#endif
