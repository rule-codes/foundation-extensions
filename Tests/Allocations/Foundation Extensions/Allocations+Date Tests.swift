#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the `Date` extensions: their arguments are dates and calendars, which the generator cannot
    /// build. They read the values of Allocations+Calendar.swift.
    extension Allocations {
        /// Wednesday 1 March 2023, 08:00 UTC.
        static let birth: Date = Date(timeIntervalSince1970: 1_677_657_600)

        @Test
        func `Date.init(exactly:in:) makes no allocation`() {
            Self.record("Date.init(exactly:in:)", expected: 0) { Benchmark.consume(Date(exactly: Self.components, in: Self.calendar)) }
        }

        @Test
        func `Date.adding(_:in:) makes no allocation`() {
            Self.record("Date.adding(_:in:)", expected: 0) { Benchmark.consume(Self.monday.adding(Self.twoDays, in: Self.calendar)) }
        }

        @Test
        func `Date.subtracting(_:in:) makes no allocation`() {
            Self.record("Date.subtracting(_:in:)", expected: 0) { Benchmark.consume(Self.monday.subtracting(Self.twoDays, in: Self.calendar)) }
        }

        @Test
        func `Date.isAfter(_:) makes no allocation`() {
            Self.record("Date.isAfter(_:)", expected: 0) { Benchmark.consume(Self.monday.isAfter(Self.afternoon)) }
        }

        @Test
        func `Date.isBefore(_:) makes no allocation`() {
            Self.record("Date.isBefore(_:)", expected: 0) { Benchmark.consume(Self.monday.isBefore(Self.afternoon)) }
        }

        @Test
        func `Date.isSameDay(as:in:) makes no allocation`() {
            Self.record("Date.isSameDay(as:in:)", expected: 0) { Benchmark.consume(Self.monday.isSameDay(as: Self.afternoon, in: Self.calendar)) }
        }

        @Test
        func `Date.isToday(in:) makes no allocation`() {
            Self.record("Date.isToday(in:)", expected: 0) { Benchmark.consume(Self.monday.isToday(in: Self.calendar)) }
        }

        @Test
        func `Date.isTomorrow(in:) makes no allocation`() {
            Self.record("Date.isTomorrow(in:)", expected: 0) { Benchmark.consume(Self.monday.isTomorrow(in: Self.calendar)) }
        }

        @Test
        func `Date.isYesterday(in:) makes no allocation`() {
            Self.record("Date.isYesterday(in:)", expected: 0) { Benchmark.consume(Self.monday.isYesterday(in: Self.calendar)) }
        }

        @Test
        func `Date.isThisWeek(in:) makes no allocation`() {
            Self.record("Date.isThisWeek(in:)", expected: 0) { Benchmark.consume(Self.monday.isThisWeek(in: Self.calendar)) }
        }

        @Test
        func `Date.isThisMonth(in:) makes no allocation`() {
            Self.record("Date.isThisMonth(in:)", expected: 0) { Benchmark.consume(Self.monday.isThisMonth(in: Self.calendar)) }
        }

        @Test
        func `Date.isThisYear(in:) makes no allocation`() {
            Self.record("Date.isThisYear(in:)", expected: 0) { Benchmark.consume(Self.monday.isThisYear(in: Self.calendar)) }
        }

        @Test
        func `Date.isWeekend(in:) makes no allocation`() {
            Self.record("Date.isWeekend(in:)", expected: 0) { Benchmark.consume(Self.monday.isWeekend(in: Self.calendar)) }
        }

        @Test
        func `Date.workday(_:in:) makes no allocation`() {
            Self.record("Date.workday(_:in:)", expected: 0) { Benchmark.consume(Self.monday.workday(.forward, in: Self.calendar)) }
        }

        @Test
        func `Date.next(_:in:) makes no allocation`() {
            Self.record("Date.next(_:in:)", expected: 0) { Benchmark.consume(Self.monday.next(Self.friday, in: Self.calendar)) }
        }

        @Test
        func `Date.previous(_:in:) makes no allocation`() {
            Self.record("Date.previous(_:in:)", expected: 0) { Benchmark.consume(Self.monday.previous(Self.friday, in: Self.calendar)) }
        }

        /// A ceiling, not a count: Foundation's Calendar.dateComponents(_:from:to:) makes 2 allocations on its own; this call makes no other.
        @Test
        func `Date.days(to:in:) makes no allocation beyond Foundation's`() {
            Self.record("Date.days(to:in:)", expected: 10) { Benchmark.consume(Self.monday.days(to: Self.afternoon, in: Self.calendar)) }
        }

        @Test
        func `Date.adding(workdays:in:) makes no allocation`() {
            Self.record("Date.adding(workdays:in:)", expected: 0) { Benchmark.consume(Self.monday.adding(workdays: 3, in: Self.calendar)) }
        }

        @Test
        func `Date.start(of:in:) makes no allocation`() {
            Self.record("Date.start(of:in:)", expected: 0) { Benchmark.consume(Self.monday.start(of: .month, in: Self.calendar)) }
        }

        @Test
        func `Date.end(of:in:) makes no allocation`() {
            Self.record("Date.end(of:in:)", expected: 0) { Benchmark.consume(Self.monday.end(of: .month, in: Self.calendar)) }
        }

        /// A ceiling, not a count: Foundation's Calendar.dateComponents(_:from:to:) makes 2 allocations on its own; this call makes no other.
        @Test
        func `Date.age(at:in:) makes no allocation beyond Foundation's`() {
            Self.record("Date.age(at:in:)", expected: 10) { Benchmark.consume(Self.birth.age(at: Self.monday, in: Self.calendar)) }
        }

        /// A ceiling, not a count: Foundation's Calendar.dateComponents(_:from:to:) makes 2 allocations on its own; this call makes no other.
        @Test
        func `Date.ago(_:in:) makes no allocation beyond Foundation's`() {
            Self.record("Date.ago(_:in:)", expected: 10) { Benchmark.consume(Self.birth.ago(Self.monday, in: Self.calendar)) }
        }

        /// A ceiling, not a count: Foundation's Calendar.dateComponents(_:from:to:) makes 2 allocations on its own; this call makes no other.
        @Test
        func `Date.until(_:in:) makes no allocation beyond Foundation's`() {
            Self.record("Date.until(_:in:)", expected: 10) { Benchmark.consume(Self.monday.until(Self.birth, in: Self.calendar)) }
        }

        /// A ceiling, not a count: Foundation's Calendar.dateComponents(_:from:to:) makes 2 allocations on its own; this call makes no other.
        @Test
        func `Date.relative(in:now:) makes no allocation beyond Foundation's`() {
            Self.record("Date.relative(in:now:)", expected: 10) { Benchmark.consume(Self.birth.relative(in: Self.calendar, now: Self.monday)) }
        }

    }
#endif
