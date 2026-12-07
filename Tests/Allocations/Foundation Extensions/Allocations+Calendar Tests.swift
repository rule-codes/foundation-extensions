#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Foundation_Extensions
    import Testing

    /// Counted calls of the `Calendar` extensions: their arguments are dates and calendars, which the generator
    /// cannot build.
    extension Allocations {
        static let calendar: Calendar = {
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = TimeZone(identifier: "UTC") ?? .gmt
            return calendar
        }()
        static let calendarIdentifier: Calendar.Identifier = .gregorian
        static let calendarTimeZone: TimeZone = TimeZone(identifier: "UTC") ?? .gmt
        /// Monday 7 December 2026, 09:20 UTC.
        static let monday: Date = Date(timeIntervalSince1970: 1_796_635_200)
        /// Monday 7 December 2026, 14:45 UTC.
        static let afternoon: Date = Date(timeIntervalSince1970: 1_796_654_700)
        static let friday: Locale.Weekday = .friday

        @Test
        func `Calendar.day(containing:) makes no allocation`() {
            Self.record("Calendar.day(containing:)", expected: 0) { Benchmark.consume(Self.calendar.day(containing: Self.monday)) }
        }

        @Test
        func `Calendar.week(containing:) makes no allocation`() {
            Self.record("Calendar.week(containing:)", expected: 0) { Benchmark.consume(Self.calendar.week(containing: Self.monday)) }
        }

        @Test
        func `Calendar.month(containing:) makes no allocation`() {
            Self.record("Calendar.month(containing:)", expected: 0) { Benchmark.consume(Self.calendar.month(containing: Self.monday)) }
        }

        @Test
        func `Calendar.year(containing:) makes no allocation`() {
            Self.record("Calendar.year(containing:)", expected: 0) { Benchmark.consume(Self.calendar.year(containing: Self.monday)) }
        }

        /// A ceiling, not a count: Foundation makes a new calendar object for a calendar whose time zone is not the default (1 allocation); this call makes no other.
        @Test
        func `Calendar.init(identifier:timeZone:) makes no allocation beyond Foundation's`() {
            Self.record("Calendar.init(identifier:timeZone:)", expected: 10) {
                Benchmark.consume(Calendar(identifier: Self.calendarIdentifier, timeZone: Self.calendarTimeZone))
            }
        }

        @Test
        func `Calendar.hour(after:in:) makes no allocation`() {
            Self.record("Calendar.hour(after:in:)", expected: 0) { Benchmark.consume(Calendar.hour(after: Self.monday, in: Self.calendar)) }
        }

        @Test
        func `Calendar.hour(after:) makes no allocation`() {
            Self.record("Calendar.hour(after:)", expected: 0) { Benchmark.consume(Self.calendar.hour(after: Self.monday)) }
        }

        @Test
        func `Calendar.date(day:time:in:) makes no allocation`() {
            Self.record("Calendar.date(day:time:in:)", expected: 0) {
                Benchmark.consume(Calendar.date(day: Self.monday, time: Self.afternoon, in: Self.calendar))
            }
        }

        @Test
        func `Calendar.date(day:time:) makes no allocation`() {
            Self.record("Calendar.date(day:time:)", expected: 0) { Benchmark.consume(Self.calendar.date(day: Self.monday, time: Self.afternoon)) }
        }

        @Test
        func `Calendar.next(_:after:in:) makes no allocation`() {
            Self.record("Calendar.next(_:after:in:)", expected: 0) {
                Benchmark.consume(Calendar.next(Self.friday, after: Self.monday, in: Self.calendar))
            }
        }

        @Test
        func `Calendar.next(_:after:) makes no allocation`() {
            Self.record("Calendar.next(_:after:)", expected: 0) { Benchmark.consume(Self.calendar.next(Self.friday, after: Self.monday)) }
        }

        @Test
        func `Locale.Weekday.number makes no allocation`() {
            Self.record("Locale.Weekday.number", expected: 0) { Benchmark.consume(Self.friday.number) }
        }
    }
#endif
