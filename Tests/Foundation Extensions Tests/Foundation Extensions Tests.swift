import Foundation
import Foundation_Extensions
import Testing

enum `Foundation Extensions Tests` {}

extension `Foundation Extensions Tests` {
    @Suite
    struct `Foundation Extensions` {

        @Test
        func `One module holds every extension`() {
            #expect(DateComponents.zero == DateComponents())
            #expect(TimeInterval.minute == 60)
        }
    }
}
