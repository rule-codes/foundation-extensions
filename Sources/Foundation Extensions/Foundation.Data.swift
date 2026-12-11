public import Foundation

extension Foundation.Data {
    public mutating func append(_ string: String) {
        self.append(contentsOf: string.utf8)
    }

    public mutating func append(
        _ string: String,
        encoding: String.Encoding
    ) throws(CocoaError) {
        guard let data = string.data(using: encoding) else {
            throw CocoaError(.fileWriteInapplicableStringEncoding)
        }
        self.append(data)
    }
}
