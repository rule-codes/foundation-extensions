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

    /// The value of one component of the moment in `calendar`, as Foundation's `Calendar.component(_:from:)` gives it.
    public func component(_ component: Calendar.Component, in calendar: Calendar) -> Int {
        calendar.component(component, from: self)
    }

    @available(*, deprecated, message: "rewrite: component(.era, in: $0)")
    public func era(in calendar: Calendar) -> Int {
        component(.era, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.year, in: $0)")
    public func year(in calendar: Calendar) -> Int {
        component(.year, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.month, in: $0)")
    public func month(in calendar: Calendar) -> Int {
        component(.month, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.day, in: $0)")
    public func day(in calendar: Calendar) -> Int {
        component(.day, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.hour, in: $0)")
    public func hour(in calendar: Calendar) -> Int {
        component(.hour, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.minute, in: $0)")
    public func minute(in calendar: Calendar) -> Int {
        component(.minute, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.second, in: $0)")
    public func second(in calendar: Calendar) -> Int {
        component(.second, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.weekday, in: $0)")
    public func weekday(in calendar: Calendar) -> Int {
        component(.weekday, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.weekdayOrdinal, in: $0)")
    public func weekdayOrdinal(in calendar: Calendar) -> Int {
        component(.weekdayOrdinal, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.quarter, in: $0)")
    public func quarter(in calendar: Calendar) -> Int {
        component(.quarter, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.weekOfMonth, in: $0)")
    public func weekOfMonth(in calendar: Calendar) -> Int {
        component(.weekOfMonth, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.weekOfYear, in: $0)")
    public func weekOfYear(in calendar: Calendar) -> Int {
        component(.weekOfYear, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.yearForWeekOfYear, in: $0)")
    public func yearForWeekOfYear(in calendar: Calendar) -> Int {
        component(.yearForWeekOfYear, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: component(.nanosecond, in: $0)")
    public func nanosecond(in calendar: Calendar) -> Int {
        component(.nanosecond, in: calendar)
    }

    @available(macOS 14, iOS 17, tvOS 17, watchOS 10, *)
    @available(*, deprecated, message: "rewrite: component(.isLeapMonth, in: $0)")
    public func isLeapMonth(in calendar: Calendar) -> Int {
        component(.isLeapMonth, in: calendar)
    }

    @available(macOS 15, iOS 18, tvOS 18, watchOS 11, *)
    @available(*, deprecated, message: "rewrite: component(.dayOfYear, in: $0)")
    public func dayOfYear(in calendar: Calendar) -> Int {
        component(.dayOfYear, in: calendar)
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

    @available(*, deprecated, message: "rewrite: adding(workdays: 1, in: $0)")
    public func nextWeekday(in calendar: Calendar) -> Date? {
        adding(workdays: 1, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: workday(.forward, in: $0)")
    public func ifWeekendThenNextWorkday(in calendar: Calendar) -> Date? {
        workday(.forward, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: workday(.backward, in: $0)")
    public func ifWeekendThenPreviousWorkday(in calendar: Calendar) -> Date? {
        workday(.backward, in: calendar)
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

    /// The calendar days from the day of this moment to the day of `date`: negative when `date` is earlier.
    public func days(to date: Date, in calendar: Calendar) -> Int? {
        calendar.dateComponents([.day], from: calendar.startOfDay(for: self), to: calendar.startOfDay(for: date)).day
    }

    @available(*, deprecated, renamed: "days(to:in:)")
    public func daysBetween(_ date: Date, in calendar: Calendar) -> Int? {
        days(to: date, in: calendar)
    }

    /// The moment `workdays` workdays later, or earlier when `workdays` is negative; weekend days are not counted.
    public func adding(workdays: Int, in calendar: Calendar) -> Date? {
        guard workdays != 0 else { return self }
        let step = workdays.signum()
        return calendar.date(byAdding: .day, value: step, to: self).flatMap { next in
            next.adding(workdays: workdays - (calendar.isDateInWeekend(next) ? 0 : step), in: calendar)
        }
    }

    @available(*, deprecated, renamed: "adding(workdays:in:)")
    public func addingBusinessDays(_ businessDays: Int, in calendar: Calendar) -> Date? {
        adding(workdays: businessDays, in: calendar)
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

    @available(*, deprecated, message: "rewrite: start(of: .month, in: $0)")
    public func firstDayOfMonth(in calendar: Calendar) -> Date? {
        start(of: .month, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: start(of: .day, in: $0)")
    public func startOfDay(in calendar: Calendar) -> Date {
        calendar.startOfDay(for: self)
    }

    @available(*, deprecated, message: "rewrite: end(of: .day, in: $0)")
    public func endOfDay(in calendar: Calendar) -> Date? {
        end(of: .day, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: start(of: .weekOfYear, in: $0)")
    public func startOfWeek(in calendar: Calendar) -> Date? {
        start(of: .weekOfYear, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: end(of: .weekOfYear, in: $0)")
    public func endOfWeek(in calendar: Calendar) -> Date? {
        end(of: .weekOfYear, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: start(of: .month, in: $0)")
    public func startOfMonth(in calendar: Calendar) -> Date? {
        start(of: .month, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: end(of: .month, in: $0)")
    public func endOfMonth(in calendar: Calendar) -> Date? {
        end(of: .month, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: start(of: .year, in: $0)")
    public func startOfYear(in calendar: Calendar) -> Date? {
        start(of: .year, in: calendar)
    }

    @available(*, deprecated, message: "rewrite: end(of: .year, in: $0)")
    public func endOfYear(in calendar: Calendar) -> Date? {
        end(of: .year, in: calendar)
    }
}

extension Date {

    public func age(at referenceDate: Date = Date(), in calendar: Calendar) -> Int? {
        calendar.dateComponents([.year], from: self, to: referenceDate).year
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

    @available(*, deprecated, renamed: "ago(_:in:)")
    public func timeAgoSince(_ date: Date = Date(), in calendar: Calendar) -> String {
        ago(date, in: calendar)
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

    @available(*, deprecated, renamed: "until(_:in:)")
    public func timeUntil(_ date: Date = Date(), in calendar: Calendar) -> String {
        until(date, in: calendar)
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

    @available(*, deprecated, renamed: "relative(in:now:)")
    public func relativeFormatted(in calendar: Calendar, now: Date = Date()) -> String {
        relative(in: calendar, now: now)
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
