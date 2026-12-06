import Foundation
import Testing

@testable import Foundation_Extensions_Foundation_Integration

enum `Foundation FormatStyle Extensions Tests` {}

extension `Foundation FormatStyle Extensions Tests` {
    @Suite
    struct `Foundation FormatStyle Extensions` {

        @Test
        func `formatted(pattern:) writes the date with the given pattern`() {
            let date = Date(timeIntervalSince1970: 0)
            #expect(date.formatted(pattern: "yyyy").count == 4)
        }
    }
}
