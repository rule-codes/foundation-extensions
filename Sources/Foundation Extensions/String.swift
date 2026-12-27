extension String {

    public static func trimmed(_ string: String) -> String {
        guard let last = string.lastIndex(where: { !$0.isWhitespace }) else { return "" }
        return String(string[...last].drop(while: \.isWhitespace))
    }

    public var trimmed: String {
        Self.trimmed(self)
    }
}
