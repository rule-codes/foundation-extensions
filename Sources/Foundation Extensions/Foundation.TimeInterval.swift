public import Foundation

extension Foundation.TimeInterval {

    public static var minute: Foundation.TimeInterval { 60 }

    public static var hour: Foundation.TimeInterval { 3600 }

    public static var day: Foundation.TimeInterval { 86400 }

    public static var week: Foundation.TimeInterval { 604800 }

    public var minutes: Foundation.TimeInterval { self * .minute }

    public var hours: Foundation.TimeInterval { self * .hour }

    public var days: Foundation.TimeInterval { self * .day }

    public var weeks: Foundation.TimeInterval { self * .week }

    /// The interval as a number of `unit`s: `5400.measured(in: .hour)` is 1.5.
    public func measured(in unit: Self) -> Double {
        self / unit
    }

    @available(*, deprecated, message: "rewrite: measured(in: .minute)")
    public var asMinutes: Double { measured(in: .minute) }

    @available(*, deprecated, message: "rewrite: measured(in: .hour)")
    public var asHours: Double { measured(in: .hour) }

    @available(*, deprecated, message: "rewrite: measured(in: .day)")
    public var asDays: Double { measured(in: .day) }

    @available(*, deprecated, message: "rewrite: measured(in: .week)")
    public var asWeeks: Double { measured(in: .week) }

    public var formattedDuration: String {
        return if self.magnitude < .minute {
            "\(Self.fixed(self, fractionDigits: 0))s"
        } else if self.magnitude < .hour {
            "\(Self.fixed(self.measured(in: .minute), fractionDigits: 0))m"
        } else if self.magnitude < .day {
            "\(Self.fixed(self.measured(in: .hour), fractionDigits: 1))h"
        } else if self.magnitude < .week {
            "\(Self.fixed(self.measured(in: .day), fractionDigits: 1))d"
        } else {
            "\(Self.fixed(self.measured(in: .week), fractionDigits: 1))w"
        }
    }

    private static func fixed(_ value: Double, fractionDigits: Int) -> String {
        let scale = fractionDigits == 0 ? 1.0 : 10.0
        let scaled = (value * scale).rounded(.toNearestOrEven)
        guard scaled.isFinite, scaled.magnitude < 1e15 else { return "\(value)" }
        guard fractionDigits > 0 else { return "\(Int(scaled))" }
        let tenths = Int(scaled.magnitude)
        return "\(scaled < 0 ? "-" : "")\(tenths / 10).\(tenths % 10)"
    }
}
