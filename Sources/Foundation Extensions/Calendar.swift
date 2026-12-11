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
        guard let interval = dateInterval(of: component, for: date) else { return nil }
        return interval.start..<interval.end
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
        calendar.nextDate(after: date, matching: DateComponents(minute: 0), matchingPolicy: .nextTime)
    }

    public func hour(after date: Date) -> Date? {
        Self.hour(after: date, in: self)
    }
}

extension Calendar {

    public static func date(day: Date, time: Date, in calendar: Calendar) -> Date? {
        calendar.date(
            bySettingHour: calendar.component(.hour, from: time),
            minute: calendar.component(.minute, from: time),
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
        weekday.number.flatMap { calendar.nextDate(after: date, matching: DateComponents(weekday: $0), matchingPolicy: .nextTime) }
    }

    public func next(_ weekday: Locale.Weekday, after date: Date) -> Date? {
        Self.next(weekday, after: date, in: self)
    }
}
