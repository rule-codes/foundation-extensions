#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    extension Allocations {
        static let interval: Foundation.TimeInterval = 5400

        @Test
        func `Foundation.TimeInterval.minute makes no allocation`() {
            Self.record("Foundation.TimeInterval.minute", expected: 0) { Benchmark.consume(Foundation.TimeInterval.minute) }
        }

        @Test
        func `Foundation.TimeInterval.hour makes no allocation`() {
            Self.record("Foundation.TimeInterval.hour", expected: 0) { Benchmark.consume(Foundation.TimeInterval.hour) }
        }

        @Test
        func `Foundation.TimeInterval.day makes no allocation`() {
            Self.record("Foundation.TimeInterval.day", expected: 0) { Benchmark.consume(Foundation.TimeInterval.day) }
        }

        @Test
        func `Foundation.TimeInterval.week makes no allocation`() {
            Self.record("Foundation.TimeInterval.week", expected: 0) { Benchmark.consume(Foundation.TimeInterval.week) }
        }

        @Test
        func `Foundation.TimeInterval.hours makes no allocation`() {
            Self.record("Foundation.TimeInterval.hours", expected: 0) { Benchmark.consume(Self.interval.hours) }
        }

        @Test
        func `Foundation.TimeInterval.measured(in:) makes no allocation`() {
            Self.record("Foundation.TimeInterval.measured(in:)", expected: 0) { Benchmark.consume(Self.interval.measured(in: .hour)) }
        }

        @Test
        func `Foundation.TimeInterval.formattedDuration makes at most one allocation`() {
            Self.record("Foundation.TimeInterval.formattedDuration", expected: 1) { Benchmark.consume(Self.interval.formattedDuration) }
        }
    }
#endif
