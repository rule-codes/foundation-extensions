import Foundation
import Testing

@testable import Foundation_Extensions

enum `Foundation DateComponents Extensions Tests` {}

extension `Foundation DateComponents Extensions Tests` {
    @Suite
    struct `Foundation DateComponents Extensions` {

        let epoch = Date(timeIntervalSince1970: 0)

        @Test
        func `negated reverses every component`() throws {
            let forward = DateComponents(day: 3, hour: 4)
            let backward = try #require(forward.negated())

            #expect(backward.day == -3)
            #expect(backward.hour == -4)
        }

        @Test
        func `adding combines two component sets`() throws {
            let combined = try #require(1.day.adding(2.hours, in: gregorian))

            #expect(combined.day == 1)
            #expect(combined.hour == 2)
        }

        @Test
        func `subtracting removes a component set`() throws {
            let difference = try #require(2.component(.weekOfYear).subtracting(3.days, in: gregorian))

            #expect(difference.weekOfYear == 1)
            #expect(difference.day == 4)

            let start = try #require(Date(exactly: DateComponents(year: 2025, month: 7, day: 1), in: gregorian))
            let moved = try #require(start.adding(difference, in: gregorian))
            #expect(start.days(to: moved, in: gregorian).day == 11)
        }

        @Test
        func `multiplied scales every component`() throws {
            let scaled = try #require(1.day.multiplied(by: 3, in: gregorian))

            #expect(scaled.day == 3)
        }

        @Test
        func `A component without a negation has no negated or subtracted result`() {
            #expect(Int.min.days.negated() == nil)
            #expect((Int.min + 1).days.negated() == nil)
            #expect((Int.min + 2).days.negated()?.day == .max - 1)
            #expect(1.day.subtracting(Int.min.days, in: gregorian, now: epoch) == nil)
        }

        @Test
        func `A multiple that does not fit an integer is refused`() {
            #expect(1.day.multiplied(by: UInt64.max, in: gregorian, now: epoch) == nil)
            #expect((Int.max - 1).days.multiplied(by: 2, in: gregorian, now: epoch) == nil)
            #expect(Int.min.days.multiplied(by: -1, in: gregorian, now: epoch) == nil)
        }

        @Test
        func `A sum past the calendar's range is refused`() {
            #expect(Int.min.component(.year).adding(1.day, in: gregorian, now: epoch) == nil)
            #expect(1.day.adding(Int.min.component(.year), in: gregorian, now: epoch) == nil)
        }

        @Test
        func `zero represents no offset`() {
            #expect(DateComponents.zero == DateComponents())
        }

        @Test
        func `Range validation rejects impossible values`() {
            #expect(DateComponents(year: 2025, month: 7, day: 26).isValid)
            #expect(!DateComponents(month: 13).isValid)
            #expect(!DateComponents(day: 32).isValid)
            #expect(!DateComponents(hour: 24).isValid)
            #expect(!DateComponents(minute: 60).isValid)
            #expect(!DateComponents(second: 60).isValid)
            #expect(!DateComponents(quarter: 5).isValid)
            #expect(!DateComponents(weekday: 8).isValid)
        }

        @Test
        func `Calendar validation rejects a leap day in a common year`() {
            #expect(DateComponents(year: 2024, month: 2, day: 29).isValid(for: gregorian))
            #expect(!DateComponents(year: 2025, month: 2, day: 29).isValid(for: gregorian))
        }

        @Test
        func `Calendar validation reads the components in their own time zone`() {
            var components = DateComponents(year: 2025, month: 3, day: 30, hour: 2, minute: 30)
            #expect(components.isValid(for: gregorian))

            components.timeZone = TimeZone(identifier: "Europe/Amsterdam")
            #expect(!components.isValid(for: gregorian))
        }

        @Test
        func `Offset-style components validate by range only`() {

            #expect(2.months.isValid(for: gregorian))
            #expect(!13.months.isValid(for: gregorian))
        }
    }
}
