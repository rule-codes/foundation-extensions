#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the `Foundation.TimeInterval` extensions, which the generator's calls did not compile for.
    extension Allocations {
        /// 1.5 hours.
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
        func `Foundation.TimeInterval.minutes makes no allocation`() {
            Self.record("Foundation.TimeInterval.minutes", expected: 0) { Benchmark.consume(Self.interval.minutes) }
        }

        @Test
        func `Foundation.TimeInterval.hours makes no allocation`() {
            Self.record("Foundation.TimeInterval.hours", expected: 0) { Benchmark.consume(Self.interval.hours) }
        }

        @Test
        func `Foundation.TimeInterval.days makes no allocation`() {
            Self.record("Foundation.TimeInterval.days", expected: 0) { Benchmark.consume(Self.interval.days) }
        }

        @Test
        func `Foundation.TimeInterval.weeks makes no allocation`() {
            Self.record("Foundation.TimeInterval.weeks", expected: 0) { Benchmark.consume(Self.interval.weeks) }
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
