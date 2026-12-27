public import Foundation

extension Date {

    public init?(exactly components: DateComponents, in calendar: Calendar) {
        guard components.isValid else { return nil }

        var calendar = calendar
        if let timeZone = components.timeZone {
            calendar.timeZone = timeZone
        }

        guard let date = calendar.date(from: components), components.agrees(with: date, in: calendar) else { return nil }

        self = date
    }
}

extension Date {

    public func adding(_ components: DateComponents, in calendar: Calendar) -> Date? {
        calendar.date(byAdding: components, to: self)
    }

    public func subtracting(_ components: DateComponents, in calendar: Calendar) -> Date? {
        components.negated().flatMap { adding($0, in: calendar) }
    }
}

extension Date {

    public func isAfter(_ date: Date) -> Bool {
        date.isBefore(self)
    }

    public func isBefore(_ date: Date) -> Bool {
        self < date
    }

    public func isSameDay(as date: Date, in calendar: Calendar) -> Bool {
        calendar.isDate(self, inSameDayAs: date)
    }
}

extension Date {

    public func isWeekend(in calendar: Calendar) -> Bool {
        calendar.isDateInWeekend(self)
    }

    public func workday(_ direction: Calendar.SearchDirection, in calendar: Calendar) -> Date? {
        let step = (direction == .backward ? -1 : 1).component(.day)
        var day: Date? = self
        for _ in 1...7 {
            if let day, !day.isWeekend(in: calendar) { return day }
            day = day?.adding(step, in: calendar)
        }
        return nil
    }
}

extension Date {

    public func next(_ weekday: Locale.Weekday, in calendar: Calendar) -> Date? {
        Calendar.next(weekday, after: self, in: calendar)
    }

    public func previous(_ weekday: Locale.Weekday, in calendar: Calendar) -> Date? {
        var day: Date? = self
        for _ in 1...7 {
            day = day?.midnight(in: calendar).adding((-1).component(.day), in: calendar)
            if let day, day.component(.weekday, in: calendar) == weekday.number { return day }
        }
        return nil
    }
}

extension Date {

    public func days(to date: Date, in calendar: Calendar) -> DateComponents {
        midnight(in: calendar).components(Self.day, to: date.midnight(in: calendar), in: calendar)
    }

    public func adding(workdays: some BinaryInteger, in calendar: Calendar) -> Date? {
        guard let count = Int(exactly: workdays)?.magnitude else { return nil }
        let (step, direction): (Int, Calendar.SearchDirection) = workdays < 0 ? (-1, .backward) : (1, .forward)
        var day = self
        for _ in 0..<count {
            let next = day.adding(step.component(.day), in: calendar)?.workday(direction, in: calendar)
            guard let next, next != day else { return nil }
            day = next
        }
        return day
    }
}

extension Date {

    public func start(of component: Calendar.Component, in calendar: Calendar) -> Date? {
        interval(of: component, in: calendar)?.start
    }

    public func end(of component: Calendar.Component, in calendar: Calendar) -> Date? {
        interval(of: component, in: calendar)?.end
    }
}

extension Date {

    func component(_ component: Calendar.Component, in calendar: Calendar) -> Int {
        calendar.component(component, from: self)
    }

    func components(_ components: Set<Calendar.Component>, to date: Date, in calendar: Calendar) -> DateComponents {
        calendar.dateComponents(components, from: self, to: date)
    }

    func interval(of component: Calendar.Component, in calendar: Calendar) -> DateInterval? {
        calendar.dateInterval(of: component, for: self)
    }

    private func midnight(in calendar: Calendar) -> Date {
        calendar.startOfDay(for: self)
    }
}

extension Date {

    private static let day: Set<Calendar.Component> = [.day]
    private static let year: Set<Calendar.Component> = [.year]
    private static let span: Set<Calendar.Component> = [.year, .month, .weekOfYear, .day, .hour, .minute, .second]
}

extension Date {

    public func age(at referenceDate: Date = Date(), in calendar: Calendar) -> DateComponents {
        components(Self.year, to: referenceDate, in: calendar)
    }

    public func ago(_ date: Date = Date(), in calendar: Calendar) -> String {
        let components = components(Self.span, to: date, in: calendar)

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

    public func until(_ date: Date = Date(), in calendar: Calendar) -> String {
        let components = date.components(Self.span, to: self, in: calendar)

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
}
