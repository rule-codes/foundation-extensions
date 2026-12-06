public import Foundation

extension Date {

    /// The moment the components name in `calendar`, or none when a component is out of its range or the calendar
    /// would move it: February 30 is no day, where `Calendar.date(from:)` reads it as March 2.
    public init?(exactly components: DateComponents, in calendar: Calendar) {
        guard components.isValid else { return nil }

        var calendar = calendar
        if let timeZone = components.timeZone {
            calendar.timeZone = timeZone
        }

        guard let date = calendar.date(from: components) else { return nil }

        let suppliedFields: [(Calendar.Component, Int?)] = [
            (.era, components.era),
            (.year, components.year),
            (.month, components.month),
            (.day, components.day),
            (.hour, components.hour),
            (.minute, components.minute),
            (.second, components.second),
            (.weekday, components.weekday),
            (.weekdayOrdinal, components.weekdayOrdinal),
            (.weekOfMonth, components.weekOfMonth),
            (.weekOfYear, components.weekOfYear),
            (.yearForWeekOfYear, components.yearForWeekOfYear),
        ]

        for (component, supplied) in suppliedFields {
            guard let supplied else { continue }
            guard calendar.component(component, from: date) == supplied else { return nil }
        }

        self = date
    }
}

extension Date {

    public func adding(_ components: DateComponents, in calendar: Calendar) -> Date? {
        calendar.date(byAdding: components, to: self)
    }

    public func subtracting(_ components: DateComponents, in calendar: Calendar) -> Date? {
        calendar.date(byAdding: components.negated(), to: self)
    }
}

extension Date {

    public func isAfter(_ date: Date) -> Bool {
        self > date
    }

    public func isBefore(_ date: Date) -> Bool {
        self < date
    }

    public func isSameDay(as date: Date, in calendar: Calendar) -> Bool {
        calendar.isDate(self, inSameDayAs: date)
    }

    public func isToday(in calendar: Calendar) -> Bool {
        calendar.isDateInToday(self)
    }

    public func isTomorrow(in calendar: Calendar) -> Bool {
        calendar.isDateInTomorrow(self)
    }

    public func isYesterday(in calendar: Calendar) -> Bool {
        calendar.isDateInYesterday(self)
    }

    public func isThisWeek(in calendar: Calendar) -> Bool {
        calendar.isDate(self, equalTo: Date(), toGranularity: .weekOfYear)
    }

    public func isThisMonth(in calendar: Calendar) -> Bool {
        calendar.isDate(self, equalTo: Date(), toGranularity: .month)
    }

    public func isThisYear(in calendar: Calendar) -> Bool {
        calendar.isDate(self, equalTo: Date(), toGranularity: .year)
    }
}

extension Date {

    public func isWeekend(in calendar: Calendar) -> Bool {
        calendar.isDateInWeekend(self)
    }

    /// The moment itself when it falls on a workday, a day outside the calendar's weekend, else the nearest workday
    /// in `direction`: `.forward` finds the first one after it, `.backward` the last one before it.
    public func workday(_ direction: Calendar.SearchDirection, in calendar: Calendar) -> Date? {
        Self.skippingWeekend(from: self, by: direction == .backward ? -1 : 1, in: calendar)
    }

    private static func skippingWeekend(from date: Date, by step: Int, in calendar: Calendar) -> Date? {
        guard calendar.isDateInWeekend(date) else { return date }
        return calendar.date(byAdding: .day, value: step, to: date).flatMap { skippingWeekend(from: $0, by: step, in: calendar) }
    }
}

extension Date {

    /// The first instant of the next `weekday` strictly after the moment.
    public func next(_ weekday: Locale.Weekday, in calendar: Calendar) -> Date? {
        Calendar.next(weekday, after: self, in: calendar)
    }

    /// The first instant of the last `weekday` strictly before the day of the moment.
    public func previous(_ weekday: Locale.Weekday, in calendar: Calendar) -> Date? {
        guard let number = weekday.number else { return nil }
        return calendar.date(byAdding: .day, value: -1, to: calendar.startOfDay(for: self)).flatMap {
            calendar.component(.weekday, from: $0) == number ? $0 : $0.previous(weekday, in: calendar)
        }
    }
}

extension Date {

    /// The calendar days from the day of this moment to the day of `date`, as the components' `day`:
    /// negative when `date` is earlier.
    public func days(to date: Date, in calendar: Calendar) -> DateComponents {
        calendar.dateComponents([.day], from: calendar.startOfDay(for: self), to: calendar.startOfDay(for: date))
    }

    /// The moment `workdays` workdays later, or earlier when `workdays` is negative; weekend days are not counted.
    public func adding(workdays: some BinaryInteger, in calendar: Calendar) -> Date? {
        Self.adding(workdays: Int(workdays), to: self, in: calendar)
    }

    private static func adding(workdays: Int, to date: Date, in calendar: Calendar) -> Date? {
        guard workdays != 0 else { return date }
        let step = workdays.signum()
        return calendar.date(byAdding: .day, value: step, to: date).flatMap { next in
            adding(workdays: workdays - (calendar.isDateInWeekend(next) ? 0 : step), to: next, in: calendar)
        }
    }
}

extension Date {

    /// The first instant of the `component` period the moment falls in: its day, week, month or year.
    public func start(of component: Calendar.Component, in calendar: Calendar) -> Date? {
        calendar.dateInterval(of: component, for: self)?.start
    }

    /// The first instant of the following `component` period: the exclusive end of this one. `Date` is
    /// continuous, so a period has no last instant; a bound one second before midnight
    /// would leave every sub-second stamp in that final second belonging to no day.
    public func end(of component: Calendar.Component, in calendar: Calendar) -> Date? {
        calendar.dateInterval(of: component, for: self)?.end
    }
}

extension Date {

    /// The whole years from this moment to `referenceDate`, as the components' `year`.
    public func age(at referenceDate: Date = Date(), in calendar: Calendar) -> DateComponents {
        calendar.dateComponents([.year], from: self, to: referenceDate)
    }

    /// How long before `date` this moment is, in English: "3 days ago", "just now".
    public func ago(_ date: Date = Date(), in calendar: Calendar) -> String {
        let components = calendar.dateComponents(
            [.year, .month, .weekOfYear, .day, .hour, .minute, .second],
            from: self,
            to: date
        )

        if let years = components.year, years > 0 {
            return years == 1 ? "1 year ago" : "\(years) years ago"
        }

        if let months = components.month, months > 0 {
            return months == 1 ? "1 month ago" : "\(months) months ago"
        }

        if let weeks = components.weekOfYear, weeks > 0 {
            return weeks == 1 ? "1 week ago" : "\(weeks) weeks ago"
        }

        if let days = components.day, days > 0 {
            return days == 1 ? "1 day ago" : "\(days) days ago"
        }

        if let hours = components.hour, hours > 0 {
            return hours == 1 ? "1 hour ago" : "\(hours) hours ago"
        }

        if let minutes = components.minute, minutes > 0 {
            return minutes == 1 ? "1 minute ago" : "\(minutes) minutes ago"
        }

        if let seconds = components.second, seconds > 0 {
            return seconds <= 10 ? "just now" : "\(seconds) seconds ago"
        }

        return "just now"
    }

    /// How long after `date` this moment is, in English: "in 3 days", "now".
    public func until(_ date: Date = Date(), in calendar: Calendar) -> String {
        let components = calendar.dateComponents(
            [.year, .month, .weekOfYear, .day, .hour, .minute, .second],
            from: date,
            to: self
        )

        if let years = components.year, years > 0 {
            return years == 1 ? "in 1 year" : "in \(years) years"
        }

        if let months = components.month, months > 0 {
            return months == 1 ? "in 1 month" : "in \(months) months"
        }

        if let weeks = components.weekOfYear, weeks > 0 {
            return weeks == 1 ? "in 1 week" : "in \(weeks) weeks"
        }

        if let days = components.day, days > 0 {
            return days == 1 ? "in 1 day" : "in \(days) days"
        }

        if let hours = components.hour, hours > 0 {
            return hours == 1 ? "in 1 hour" : "in \(hours) hours"
        }

        if let minutes = components.minute, minutes > 0 {
            return minutes == 1 ? "in 1 minute" : "in \(minutes) minutes"
        }

        if let seconds = components.second, seconds > 0 {
            return seconds <= 10 ? "now" : "in \(seconds) seconds"
        }

        return "now"
    }

    /// The moment relative to `now`, in English: "now", "yesterday", "tomorrow", "3 days ago", "in 2 hours".
    public func relative(in calendar: Calendar, now: Date = Date()) -> String {
        if self.isToday(in: calendar) {
            if abs(self.timeIntervalSince(now)) < 60 {
                "now"
            } else if self < now {
                self.ago(now, in: calendar)
            } else {
                self.until(now, in: calendar)
            }
        } else if self.isYesterday(in: calendar) {
            "yesterday"
        } else if self.isTomorrow(in: calendar) {
            "tomorrow"
        } else if self < now {
            self.ago(now, in: calendar)
        } else {
            self.until(now, in: calendar)
        }
    }
}

extension Date {

    /// The moment written with the `DateFormatter` pattern `pattern`, such as `yyyy-MM-dd`, in the formatter's default
    /// locale and time zone.
    public func formatted(pattern: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = pattern
        return formatter.string(from: self)
    }
}
