public import Foundation

extension Int {

    public func component(_ component: Calendar.Component) -> DateComponents {
        var components = DateComponents()
        components.setValue(self, for: component)
        return components
    }

    public var day: DateComponents { DateComponents(day: self) }

    public var days: DateComponents { day }

    public var month: DateComponents { DateComponents(month: self) }

    public var months: DateComponents { month }

    public var hour: DateComponents { DateComponents(hour: self) }

    public var hours: DateComponents { hour }
}
