public import Foundation

extension Foundation.TimeInterval {

    public static var minute: Foundation.TimeInterval { 60 }

    public static var hour: Foundation.TimeInterval { 3600 }

    public static var day: Foundation.TimeInterval { 86400 }

    public static var week: Foundation.TimeInterval { 604800 }

    public var hours: Foundation.TimeInterval { self * .hour }

    public func measured(in unit: Self) -> Double {
        self / unit
    }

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
        guard scaled.magnitude < 1e15, let whole = Int(exactly: scaled) else { return "\(value)" }
        guard fractionDigits > 0 else { return "\(whole)" }
        return "\(whole < 0 ? "-" : "")\(whole.magnitude / 10).\(whole.magnitude % 10)"
    }
}
