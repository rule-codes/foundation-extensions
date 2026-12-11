public import Foundation

extension Locale.Weekday {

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
