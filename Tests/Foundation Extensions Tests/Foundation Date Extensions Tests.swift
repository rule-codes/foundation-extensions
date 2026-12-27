import Foundation
import Testing

@testable import Foundation_Extensions

let gregorian: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "UTC")!
    calendar.locale = Locale(identifier: "en_US_POSIX")
    calendar.firstWeekday = 1
    calendar.minimumDaysInFirstWeek = 1
    return calendar
}()

enum `Foundation Date Extensions Tests` {}

extension `Foundation Date Extensions Tests` {
    @Suite
    struct `Foundation Date Extensions` {
    }
}

extension `Foundation Date Extensions Tests`.`Foundation Date Extensions` {
    @Suite
    struct Creation {

        @Test
        func `Valid components produce a date that round-trips`() throws {
            let date = try #require(
                Date(exactly: DateComponents(year: 2025, month: 7, day: 26, hour: 15, minute: 30, second: 45), in: gregorian)
            )

            #expect(gregorian.component(.year, from: date) == 2025)
            #expect(gregorian.component(.month, from: date) == 7)
            #expect(gregorian.component(.day, from: date) == 26)
            #expect(gregorian.component(.hour, from: date) == 15)
            #expect(gregorian.component(.minute, from: date) == 30)
            #expect(gregorian.component(.second, from: date) == 45)
        }

        @Test
        func `Time components default to the start of the day`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            #expect(gregorian.component(.hour, from: date) == 0)
            #expect(gregorian.component(.minute, from: date) == 0)
            #expect(gregorian.component(.second, from: date) == 0)
        }

        @Test
        func `A day that does not exist in the month is rejected`() {
            #expect(Date(exactly: DateComponents(year: 2025, month: 2, day: 30), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 2, day: 29), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 4, day: 31), in: gregorian) == nil)
        }

        @Test
        func `Components with a time zone are read in that time zone`() throws {
            let tokyo = TimeZone(identifier: "Asia/Tokyo")!
            let midnight = try #require(Date(exactly: DateComponents(timeZone: tokyo, year: 2025, month: 7, day: 26), in: gregorian))

            #expect(midnight == Date(exactly: DateComponents(year: 2025, month: 7, day: 25, hour: 15), in: gregorian))
        }

        @Test
        func `A leap day is accepted in a leap year`() {
            #expect(Date(exactly: DateComponents(year: 2024, month: 2, day: 29), in: gregorian) != nil)
        }

        @Test
        func `Out-of-range components are rejected`() {
            #expect(Date(exactly: DateComponents(year: 2025, month: 13, day: 1), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 0, day: 1), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 1, day: 0), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 1, day: 1, hour: 24), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 1, day: 1, minute: 60), in: gregorian) == nil)
            #expect(Date(exactly: DateComponents(year: 2025, month: 1, day: 1, second: 60), in: gregorian) == nil)
        }
    }

    @Suite
    struct Arithmetic {

        @Test
        func `Adding components advances the date`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let later = try #require(date.adding(1.day, in: gregorian))

            #expect(gregorian.component(.day, from: later) == 27)
        }

        @Test
        func `Subtracting components rewinds the date`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let earlier = try #require(date.subtracting(1.day, in: gregorian))

            #expect(gregorian.component(.day, from: earlier) == 25)
        }

        @Test
        func `Subtracting a component without a negation gives no date`() {
            #expect(Date(timeIntervalSince1970: 0).subtracting(Int.min.days, in: gregorian) == nil)
        }

        @Test
        func `Adding a month crosses the year boundary`() throws {
            let december = try #require(Date(exactly: DateComponents(year: 2025, month: 12, day: 15), in: gregorian))
            let january = try #require(december.adding(1.month, in: gregorian))

            #expect(gregorian.component(.year, from: january) == 2026)
            #expect(gregorian.component(.month, from: january) == 1)
        }
    }

    @Suite
    struct Comparisons {

        @Test
        func `isAfter and isBefore order two dates`() throws {
            let earlier = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 25), in: gregorian))
            let later = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            #expect(later.isAfter(earlier))
            #expect(earlier.isBefore(later))
            #expect(!earlier.isAfter(later))
            #expect(!earlier.isAfter(earlier))
            #expect(!earlier.isBefore(earlier))
        }

        @Test
        func `isSameDay ignores the time of day`() throws {
            let morning = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26, hour: 9), in: gregorian))
            let evening = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26, hour: 21), in: gregorian))
            let nextDay = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 27), in: gregorian))

            #expect(morning.isSameDay(as: evening, in: gregorian))
            #expect(!morning.isSameDay(as: nextDay, in: gregorian))
        }
    }

    @Suite
    struct `Component Access` {

        @Test
        func `Weekday reflects the fixed calendar`() throws {

            let saturday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            #expect(gregorian.component(.weekday, from: saturday) == 7)

            let monday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))
            #expect(gregorian.component(.weekday, from: monday) == 2)
        }

        @Test
        func `Quarter follows the month`() throws {
            let july = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            #expect(gregorian.component(.quarter, from: july) == 3)
        }

        @Test
        func `Era is the common era`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            #expect(gregorian.component(.era, from: date) == 1)
        }
    }

    @Suite
    struct `Period Boundaries` {

        @Test
        func `End of day is the next midnight, exclusive`() throws {
            let noon = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26, hour: 12), in: gregorian))

            let start = try #require(noon.start(of: .day, in: gregorian))
            #expect(start == Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            let end = try #require(noon.end(of: .day, in: gregorian))
            #expect(end == Date(exactly: DateComponents(year: 2025, month: 7, day: 27), in: gregorian))

            let day = try #require(gregorian.day(containing: noon))
            #expect(day == start..<end)
            #expect(day.contains(end.addingTimeInterval(-0.5)))
            #expect(!day.contains(end))
        }

        @Test
        func `Day is bounded by the calendar it is asked in`() throws {
            var tokyo = gregorian
            tokyo.timeZone = TimeZone(identifier: "Asia/Tokyo")!
            let moment = Date(timeIntervalSince1970: 1_234_567_890)

            let day = try #require(gregorian.day(containing: moment))
            #expect(day.lowerBound == Date(exactly: DateComponents(year: 2009, month: 2, day: 13), in: gregorian))
            #expect(day.contains(moment))

            let ahead = try #require(tokyo.day(containing: moment))
            #expect(ahead.lowerBound == Date(exactly: DateComponents(year: 2009, month: 2, day: 14), in: tokyo))
            #expect(ahead.contains(moment))
        }

        @Test
        func `End of month is the first instant of the next month`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            #expect(date.start(of: .month, in: gregorian) == Date(exactly: DateComponents(year: 2025, month: 7, day: 1), in: gregorian))
            #expect(date.end(of: .month, in: gregorian) == Date(exactly: DateComponents(year: 2025, month: 8, day: 1), in: gregorian))
            #expect(gregorian.month(containing: date)?.contains(date) == true)
        }

        @Test
        func `First and last day of month`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 2, day: 10), in: gregorian))

            #expect(date.start(of: .month, in: gregorian).map { gregorian.component(.day, from: $0) } == 1)

            let lastDay = date.end(of: .month, in: gregorian).flatMap { gregorian.date(byAdding: .day, value: -1, to: $0) }
            #expect(lastDay.map { gregorian.component(.day, from: $0) } == 28)
        }

        @Test
        func `End of year is the first instant of the next year`() throws {
            let date = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            #expect(date.start(of: .year, in: gregorian) == Date(exactly: DateComponents(year: 2025, month: 1, day: 1), in: gregorian))
            #expect(date.end(of: .year, in: gregorian) == Date(exactly: DateComponents(year: 2026, month: 1, day: 1), in: gregorian))
            #expect(gregorian.year(containing: date)?.contains(date) == true)
        }

        @Test
        func `Week starts on the configured first weekday and ends a week later`() throws {
            let saturday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))

            let start = try #require(saturday.start(of: .weekOfYear, in: gregorian))
            #expect(gregorian.component(.weekday, from: start) == gregorian.firstWeekday)
            #expect(start <= saturday)

            let end = try #require(saturday.end(of: .weekOfYear, in: gregorian))
            #expect(end > saturday)
            #expect(end.days(to: start, in: gregorian).day == -7)
            #expect(gregorian.week(containing: saturday) == start..<end)
        }
    }

    @Suite
    struct `Weekday Navigation` {

        @Test
        func `next returns the following occurrence of a weekday`() throws {
            let monday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))
            let wednesday = try #require(monday.next(.wednesday, in: gregorian))

            #expect(gregorian.component(.weekday, from: wednesday) == 4)
            #expect(wednesday > monday)
        }

        @Test
        func `previous returns the preceding occurrence of a weekday`() throws {
            let friday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 25), in: gregorian))
            let wednesday = try #require(friday.previous(.wednesday, in: gregorian))

            #expect(gregorian.component(.weekday, from: wednesday) == 4)
            #expect(wednesday < friday)
            #expect(friday.previous(.friday, in: gregorian) == Date(exactly: DateComponents(year: 2025, month: 7, day: 18), in: gregorian))
        }

        @Test
        func `A date before the calendar's first day has no previous weekday`() {
            #expect(Date(timeIntervalSinceReferenceDate: -.infinity).previous(.friday, in: gregorian) == nil)
        }
    }

    @Suite
    struct `Weekends and Spans` {

        @Test
        func `Weekend detection`() throws {
            let saturday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let monday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))

            #expect(saturday.isWeekend(in: gregorian))
            #expect(!monday.isWeekend(in: gregorian))
        }

        @Test
        func `A weekend date rolls forward to the next workday`() throws {
            let saturday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let workday = try #require(saturday.workday(.forward, in: gregorian))

            #expect(gregorian.component(.day, from: workday) == 28)
            #expect(!workday.isWeekend(in: gregorian))
        }

        @Test
        func `A weekend date rolls back to the previous workday`() throws {
            let saturday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let workday = try #require(saturday.workday(.backward, in: gregorian))

            #expect(gregorian.component(.day, from: workday) == 25)
            #expect(!workday.isWeekend(in: gregorian))
        }

        @Test
        func `A weekday is left untouched`() throws {
            let monday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))

            #expect(monday.workday(.forward, in: gregorian) == monday)
            #expect(monday.workday(.backward, in: gregorian) == monday)
        }

        @Test
        func `daysBetween counts whole days and is signed`() throws {
            let start = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 26), in: gregorian))
            let end = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))

            #expect(start.days(to: end, in: gregorian).day == 2)
            #expect(end.days(to: start, in: gregorian).day == -2)
            #expect(start.days(to: start, in: gregorian).day == 0)
        }

        @Test
        func `Business days skip the weekend`() throws {
            let friday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 25), in: gregorian))
            let nextBusinessDay = try #require(friday.adding(workdays: 1, in: gregorian))

            #expect(gregorian.component(.day, from: nextBusinessDay) == 28)
        }

        @Test
        func `Negative business days walk backwards`() throws {
            let monday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 28), in: gregorian))
            let previousBusinessDay = try #require(monday.adding(workdays: -1, in: gregorian))

            #expect(gregorian.component(.day, from: previousBusinessDay) == 25)
        }

        @Test
        func `Five thousand weeks of business days are as many whole weeks`() throws {
            let friday = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 25), in: gregorian))

            #expect(friday.adding(workdays: 25_000, in: gregorian) == friday.adding(35_000.days, in: gregorian))
            #expect(friday.adding(workdays: 0, in: gregorian) == friday)
        }

        @Test
        func `Business days past the calendar's last day give no date`() {
            #expect(Date(timeIntervalSinceReferenceDate: .infinity).adding(workdays: 3, in: gregorian) == nil)
            #expect(Date(timeIntervalSince1970: 0).adding(workdays: UInt64.max, in: gregorian) == nil)
        }

        @Test
        func `A calendar that ends in a weekend has no workday after it`() {
            var iranian = gregorian
            iranian.locale = Locale(identifier: "fa_IR")

            #expect(Date(timeIntervalSinceReferenceDate: .infinity).workday(.forward, in: iranian) == nil)
        }
    }

    @Suite
    struct `Relative Description` {

        @Test
        func `age counts whole years`() throws {
            let birth = try #require(Date(exactly: DateComponents(year: 2000, month: 1, day: 1), in: gregorian))
            let reference = try #require(Date(exactly: DateComponents(year: 2025, month: 1, day: 1), in: gregorian))

            #expect(birth.age(at: reference, in: gregorian).year == 25)
        }

        static let descriptions: [(DateComponents, past: String, future: String)] = [
            (DateComponents(second: 0), "just now", "now"),
            (DateComponents(second: 1), "just now", "now"),
            (DateComponents(second: 10), "just now", "now"),
            (DateComponents(second: 11), "11 seconds ago", "in 11 seconds"),
            (DateComponents(minute: 1), "1 minute ago", "in 1 minute"),
            (DateComponents(minute: 2), "2 minutes ago", "in 2 minutes"),
            (DateComponents(hour: 1), "1 hour ago", "in 1 hour"),
            (DateComponents(hour: 23, minute: 59), "23 hours ago", "in 23 hours"),
            (DateComponents(day: 1), "1 day ago", "in 1 day"),
            (DateComponents(day: 6), "6 days ago", "in 6 days"),
            (DateComponents(day: 7), "1 week ago", "in 1 week"),
            (DateComponents(day: 15), "2 weeks ago", "in 2 weeks"),
            (DateComponents(month: 1), "1 month ago", "in 1 month"),
            (DateComponents(month: 11), "11 months ago", "in 11 months"),
            (DateComponents(year: 1), "1 year ago", "in 1 year"),
            (DateComponents(year: 2, month: 3), "2 years ago", "in 2 years"),
        ]

        @Test(arguments: descriptions)
        func `ago and until name the largest whole unit`(distance: DateComponents, past: String, future: String) throws {
            let start = try #require(Date(exactly: DateComponents(year: 2025, month: 1, day: 1), in: gregorian))
            let end = try #require(start.adding(distance, in: gregorian))

            #expect(start.ago(end, in: gregorian) == past)
            #expect(end.until(start, in: gregorian) == future)
        }

        @Test
        func `A moment on the other side is described as now`() {
            let earlier = Date(timeIntervalSince1970: 0)
            let later = Date(timeIntervalSince1970: 100_000_000)

            #expect(later.ago(earlier, in: gregorian) == "just now")
            #expect(earlier.until(later, in: gregorian) == "now")
        }
    }
}
