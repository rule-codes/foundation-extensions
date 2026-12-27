public import Foundation

extension Int {

    public func component(_ component: Calendar.Component) -> DateComponents {
        var components = DateComponents.zero
        components.setValue(self, for: component)
        return components
    }

    public var day: DateComponents { component(.day) }

    public var days: DateComponents { day }

    public var month: DateComponents { component(.month) }

    public var months: DateComponents { month }

    public var hour: DateComponents { component(.hour) }

    public var hours: DateComponents { hour }
}
