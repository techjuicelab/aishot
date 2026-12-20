// The original pasteboard generation must be captured before the first ⌘V.
// The second generation is the ownership returned by clearContents(), not a
// later observation that could already belong to another copy.
enum FollowUpPaste: Equatable {
    case sent, clipboardChanged, writeFailed, destinationUnavailable

    static func send(imageGeneration: Int, generation: () -> Int,
                     waitForImage: () -> Void, writeText: () -> Int?,
                     waitForText: () -> Void, paste: () -> Bool) -> Self {
        guard generation() == imageGeneration else { return .clipboardChanged }
        waitForImage()
        guard generation() == imageGeneration else { return .clipboardChanged }
        guard let textGeneration = writeText() else { return .writeFailed }
        waitForText()
        guard generation() == textGeneration else { return .clipboardChanged }
        return paste() ? .sent : .destinationUnavailable
    }
}
