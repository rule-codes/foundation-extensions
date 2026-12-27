public import Foundation

extension Calendar {

    public func day(containing date: Date) -> Range<Date>? {
        period(.day, containing: date)
    }

    public func week(containing date: Date) -> Range<Date>? {
        period(.weekOfYear, containing: date)
    }

    public func month(containing date: Date) -> Range<Date>? {
        period(.month, containing: date)
    }

    public func year(containing date: Date) -> Range<Date>? {
        period(.year, containing: date)
    }

    private func period(_ component: Calendar.Component, containing date: Date) -> Range<Date>? {
        date.interval(of: component, in: self).map { $0.start..<$0.end }
    }
}

extension Calendar {

    public init(identifier: Identifier, timeZone: TimeZone) {
        self.init(identifier: identifier)
        self.timeZone = timeZone
    }
}

extension Calendar {

    public static func hour(after date: Date, in calendar: Calendar) -> Date? {
        calendar.first(matching: 0.component(.minute), after: date)
    }

    public func hour(after date: Date) -> Date? {
        Self.hour(after: date, in: self)
    }

    private func first(matching components: DateComponents, after date: Date) -> Date? {
        nextDate(after: date, matching: components, matchingPolicy: .nextTime)
    }
}

extension Calendar {

    public static func date(day: Date, time: Date, in calendar: Calendar) -> Date? {
        calendar.date(
            bySettingHour: time.component(.hour, in: calendar),
            minute: time.component(.minute, in: calendar),
            second: 0,
            of: day
        )
    }

    public func date(day: Date, time: Date) -> Date? {
        Self.date(day: day, time: time, in: self)
    }
}

extension Calendar {

    public static func next(_ weekday: Locale.Weekday, after date: Date, in calendar: Calendar) -> Date? {
        weekday.number.flatMap { calendar.first(matching: $0.component(.weekday), after: date) }
    }

    public func next(_ weekday: Locale.Weekday, after date: Date) -> Date? {
        Self.next(weekday, after: date, in: self)
    }
}
