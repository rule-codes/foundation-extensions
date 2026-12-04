public import Foundation

extension Locale.Weekday {

    /// The weekday as `Calendar` numbers it: Sunday is 1, Saturday 7; none for a weekday
    /// Foundation adds after these seven.
    public var number: Int? {
        switch self {
        case .sunday: 1
        case .monday: 2
        case .tuesday: 3
        case .wednesday: 4
        case .thursday: 5
        case .friday: 6
        case .saturday: 7
        @unknown default: nil
        }
    }
}
