extension String {

    public static func trimmed(_ string: String) -> String {
        guard let first = string.firstIndex(where: { !$0.isWhitespace }),
            let last = string.lastIndex(where: { !$0.isWhitespace })
        else { return "" }
        return String(string[first...last])
    }

    public var trimmed: String {
        Self.trimmed(self)
    }
}
