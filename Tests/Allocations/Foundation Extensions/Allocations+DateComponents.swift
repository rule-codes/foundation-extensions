#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the `DateComponents` and `Int` extensions that take or return components the generator
    /// cannot build or call. They read the values of Allocations+Calendar.swift.
    extension Allocations {
        static let twoDays: DateComponents = DateComponents(day: 2)
        /// 1 March 2024, a day that exists.
        static let components: DateComponents = DateComponents(year: 2024, month: 3, day: 1)
        static let three: Int = 3

        @Test
        func `DateComponents.adding(_:in:now:) makes no allocation`() {
            Self.record("DateComponents.adding(_:in:now:)", expected: 0) { Benchmark.consume(Self.twoDays.adding(Self.components, in: Self.calendar, now: Self.monday)) }
        }

        @Test
        func `DateComponents.subtracting(_:in:now:) makes no allocation`() {
            Self.record("DateComponents.subtracting(_:in:now:)", expected: 0) { Benchmark.consume(Self.twoDays.subtracting(Self.components, in: Self.calendar, now: Self.monday)) }
        }

        @Test
        func `DateComponents.multiplied(by:in:now:) makes no allocation`() {
            Self.record("DateComponents.multiplied(by:in:now:)", expected: 0) { Benchmark.consume(Self.twoDays.multiplied(by: 3, in: Self.calendar, now: Self.monday)) }
        }

        @Test
        func `DateComponents.isValid(for:) makes no allocation`() {
            Self.record("DateComponents.isValid(for:)", expected: 0) { Benchmark.consume(Self.components.isValid(for: Self.calendar)) }
        }

        @Test
        func `DateComponents.negated() makes no allocation`() {
            Self.record("DateComponents.negated()", expected: 0) { Benchmark.consume(Self.twoDays.negated()) }
        }

        @Test
        func `DateComponents.zero makes no allocation`() {
            Self.record("DateComponents.zero", expected: 0) { Benchmark.consume(DateComponents.zero) }
        }

        @Test
        func `DateComponents.isValid makes no allocation`() {
            Self.record("DateComponents.isValid", expected: 0) { Benchmark.consume(Self.components.isValid) }
        }

        @Test
        func `Int.component(_:) makes no allocation`() {
            Self.record("Int.component(_:)", expected: 0) { Benchmark.consume(Self.three.component(.weekOfYear)) }
        }
    }
#endif
