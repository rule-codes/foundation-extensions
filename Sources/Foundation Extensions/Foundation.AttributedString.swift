#if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)

    public import Foundation

    extension Foundation.AttributedString {
        public init(_ text: String, emphasizing ranges: [Range<String.Index>]) {
            self = ranges.reduce(into: AttributedString(text)) { marked, range in
                if let range = Range(range, in: marked) { marked[range].inlinePresentationIntent = .stronglyEmphasized }
            }
        }

        /// The text without its markers, with each stretch from `open` to the next `close` strongly emphasized. A
        /// `close` with no `open` before it is dropped; an `open` with no `close` after it emphasizes up to the next
        /// `open` or the end.
        public init(highlighting text: String, open: String, close: String) {
            var plain = ""
            plain.reserveCapacity(text.utf8.count)
            Self.segments(of: text, open: open, close: close) { segment, _ in plain += segment }
            var marked = AttributedString(plain)
            var offset = 0
            Self.segments(of: text, open: open, close: close) { segment, emphasized in
                let start = plain.utf8.index(plain.utf8.startIndex, offsetBy: offset)
                offset += segment.utf8.count
                guard emphasized else { return }
                let end = plain.utf8.index(plain.utf8.startIndex, offsetBy: offset)
                if let range = Range(start..<end, in: marked) { marked[range].inlinePresentationIntent = .stronglyEmphasized }
            }
            self = marked
        }

        /// Calls `body` with each stretch of `text` between markers, in order, and whether it is emphasized.
        private static func segments(
            of text: String,
            open: String,
            close: String,
            _ body: (Substring, Bool) -> Void
        ) {
            func plain(_ part: Substring) {
                var rest = part
                while !close.isEmpty, let marker = rest.firstRange(of: close) {
                    body(rest[..<marker.lowerBound], false)
                    rest = rest[marker.upperBound...]
                }
                body(rest, false)
            }
            guard !open.isEmpty, let first = text.firstRange(of: open) else {
                plain(text[...])
                return
            }
            plain(text[..<first.lowerBound])
            var rest = text[first.upperBound...]
            while true {
                let next = rest.firstRange(of: open)
                let part = next.map { rest[..<$0.lowerBound] } ?? rest
                if !close.isEmpty, let marker = part.firstRange(of: close) {
                    body(part[..<marker.lowerBound], true)
                    plain(part[marker.upperBound...])
                } else {
                    body(part, true)
                }
                guard let next else { return }
                rest = rest[next.upperBound...]
            }
        }
    }

#endif
