public import Foundation

extension DateComponents {

    /// The components the arithmetic below reads and writes: every component but the era, the calendar, the time
    /// zone and the leap month.
    public static let all: Set<Calendar.Component> = [
        .nanosecond, .second, .minute, .hour,
        .day, .month, .year, .yearForWeekOfYear,
        .weekOfYear, .weekday, .quarter, .weekdayOrdinal,
        .weekOfMonth,
    ]
}

extension DateComponents {

    public func adding(_ other: DateComponents, in calendar: Calendar, now: Date = Date()) -> DateComponents {
        guard let intermediateDate = calendar.date(byAdding: self, to: now),
            let finalDate = calendar.date(byAdding: other, to: intermediateDate)
        else {
            return DateComponents()
        }

        return calendar.dateComponents(DateComponents.all, from: now, to: finalDate)
    }

    public func subtracting(_ other: DateComponents, in calendar: Calendar, now: Date = Date()) -> DateComponents {
        guard let date1 = calendar.date(byAdding: self, to: now),
            let date2 = calendar.date(byAdding: other.negated(), to: date1)
        else {
            return DateComponents()
        }
        return calendar.dateComponents(DateComponents.all, from: now, to: date2)
    }

    public func multiplied(by factor: some BinaryInteger, in calendar: Calendar, now: Date = Date()) -> DateComponents {
        var result = DateComponents()

        for component in DateComponents.all {
            if let value = self.value(for: component) {
                result.setValue(value * Int(factor), for: component)
            }
        }

        guard let finalDate = calendar.date(byAdding: result, to: now) else {
            return DateComponents()
        }

        return calendar.dateComponents(DateComponents.all, from: now, to: finalDate)
    }

    public func negated() -> DateComponents {
        var result = self
        for component in DateComponents.all {
            if let value = self.value(for: component) {
                result.setValue(-value, for: component)
            }
        }
        return result
    }

    public static var zero: DateComponents {
        return DateComponents()
    }

    public var isValid: Bool {

        if let month = self.month, month < 1 || month > 12 { return false }
        if let day = self.day, day < 1 || day > 31 { return false }
        if let hour = self.hour, hour < 0 || hour > 23 { return false }
        if let minute = self.minute, minute < 0 || minute > 59 { return false }
        if let second = self.second, second < 0 || second > 59 { return false }
        if let weekday = self.weekday, weekday < 1 || weekday > 7 { return false }
        if let quarter = self.quarter, quarter < 1 || quarter > 4 { return false }

        return true
    }

    public func isValid(for calendar: Calendar) -> Bool {
        guard self.isValid else { return false }

        guard self.year != nil || self.yearForWeekOfYear != nil else {
            return true
        }

        var calendar = calendar
        if let timeZone = self.timeZone {
            calendar.timeZone = timeZone
        }

        guard let date = calendar.date(from: self) else { return false }

        return self.agrees(with: date, in: calendar)
    }
}


extension DateComponents {

    /// Whether every component these components hold is the one `date` has in `calendar`.
    func agrees(with date: Date, in calendar: Calendar) -> Bool {
        func agrees(_ component: Calendar.Component, _ supplied: Int?) -> Bool {
            supplied.map { calendar.component(component, from: date) == $0 } ?? true
        }
        return agrees(.era, self.era) && agrees(.year, self.year) && agrees(.month, self.month)
            && agrees(.day, self.day) && agrees(.hour, self.hour) && agrees(.minute, self.minute)
            && agrees(.second, self.second) && agrees(.weekday, self.weekday)
            && agrees(.weekdayOrdinal, self.weekdayOrdinal) && agrees(.weekOfMonth, self.weekOfMonth)
            && agrees(.weekOfYear, self.weekOfYear) && agrees(.yearForWeekOfYear, self.yearForWeekOfYear)
    }
}
