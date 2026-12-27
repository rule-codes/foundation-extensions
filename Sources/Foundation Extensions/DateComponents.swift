public import Foundation

extension DateComponents {

    public static let all: Set<Calendar.Component> = [
        .nanosecond, .second, .minute, .hour,
        .day, .month, .year, .yearForWeekOfYear,
        .weekOfYear, .weekday, .quarter, .weekdayOrdinal,
        .weekOfMonth,
    ]
}

extension DateComponents {

    public func adding(_ other: DateComponents, in calendar: Calendar, now: Date = Date()) -> DateComponents? {
        now.adding(self, in: calendar)
            .flatMap { $0.adding(other, in: calendar) }
            .map { now.components(DateComponents.all, to: $0, in: calendar) }
    }

    public func subtracting(_ other: DateComponents, in calendar: Calendar, now: Date = Date()) -> DateComponents? {
        other.negated().flatMap { adding($0, in: calendar, now: now) }
    }

    public func multiplied(by factor: some BinaryInteger, in calendar: Calendar, now: Date = Date()) -> DateComponents? {
        Int(exactly: factor)
            .flatMap { factor in
                replacingValues(in: .zero) { value in
                    let (product, overflow) = value.multipliedReportingOverflow(by: factor)
                    return overflow ? nil : product
                }
            }
            .flatMap { now.adding($0, in: calendar) }
            .map { now.components(DateComponents.all, to: $0, in: calendar) }
    }

    public func negated() -> DateComponents? {
        replacingValues(in: self) { value in value == .min ? nil : -value }
    }

    private func replacingValues(in components: DateComponents, _ transform: (Int) -> Int?) -> DateComponents? {
        var result = components
        for component in DateComponents.all {
            guard let value = value(for: component) else { continue }
            guard let replacement = transform(value), replacement != .max else { return nil }
            result.setValue(replacement, for: component)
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
        guard self.year != nil || self.yearForWeekOfYear != nil else { return self.isValid }
        return Date(exactly: self, in: calendar) != nil
    }
}

extension DateComponents {

    func agrees(with date: Date, in calendar: Calendar) -> Bool {
        func agrees(_ component: Calendar.Component, _ supplied: Int?) -> Bool {
            supplied.map { date.component(component, in: calendar) == $0 } ?? true
        }
        return agrees(.era, self.era) && agrees(.year, self.year) && agrees(.month, self.month)
            && agrees(.day, self.day) && agrees(.hour, self.hour) && agrees(.minute, self.minute)
            && agrees(.second, self.second) && agrees(.weekday, self.weekday)
            && agrees(.weekdayOrdinal, self.weekdayOrdinal) && agrees(.weekOfMonth, self.weekOfMonth)
            && agrees(.weekOfYear, self.weekOfYear) && agrees(.yearForWeekOfYear, self.yearForWeekOfYear)
    }
}
