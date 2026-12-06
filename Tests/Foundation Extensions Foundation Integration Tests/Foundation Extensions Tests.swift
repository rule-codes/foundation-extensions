import Foundation
import Foundation_Extensions_Foundation_Integration
import Testing

enum `Foundation Extensions Tests` {}

extension `Foundation Extensions Tests` {
    @Suite
    struct `Foundation Extensions` {

        @Test
        func `The integration module holds the Foundation extensions`() {
            #expect(DateComponents.zero == DateComponents())
            #expect(TimeInterval.minute == 60)
        }
    }
}
