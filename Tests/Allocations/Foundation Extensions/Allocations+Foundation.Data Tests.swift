#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the mutating `Foundation.Data` extensions: each appends a few bytes to an empty value. On
    /// macOS those bytes fit in the value itself (0 allocations). On Linux Foundation makes 2 allocations for any
    /// `Data` that holds bytes, `Data([1, 2, 3, 4])` included, so each count is a ceiling of 10.
    extension Allocations {
        static let text: String = "rule"

        /// A ceiling, not a count: on Linux Foundation's Data makes 2 allocations to hold the bytes; this call
        /// makes no other.
        @Test
        func `Foundation.Data.append(_:) makes no allocation beyond Foundation's`() {
            Self.record("Foundation.Data.append(_:)", expected: 10) {
                var data = Data()
                data.append(Self.text)
                Benchmark.consume(data)
            }
        }

        /// A ceiling, not a count: on Linux Foundation's String.data(using:) and Data.append(_:) make 2 allocations
        /// each to hold the bytes; this call makes no other.
        @Test
        func `Foundation.Data.append(_:encoding:) makes no allocation beyond Foundation's`() {
            Self.record("Foundation.Data.append(_:encoding:)", expected: 10) {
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
