// swiftc tests/follow-up/main.swift FollowUpPaste.swift -o /tmp/aishot-follow-up-tests
// No system clipboard or synthetic keystrokes are used.
enum Interruption: CaseIterable {
    case none, beforeWaiting, readingImage, writingText, readingText, writeFailure, closedApp
}

for step in Interruption.allCases {
    var contents = "image", generation = 10, pastes: [String] = []
    func copyElsewhere() { contents = "user copy"; generation += 1 }
    if step == .beforeWaiting { copyElsewhere() }
    let outcome = FollowUpPaste.send(
        imageGeneration: 10, generation: { generation },
        waitForImage: { if step == .readingImage { copyElsewhere() } },
        writeText: {
            guard step != .writeFailure else { return nil }
            generation += 1
            let owner = generation
            contents = "OCR"
            if step == .writingText { copyElsewhere() }
            return owner
        },
        waitForText: { if step == .readingText { copyElsewhere() } },
        paste: {
            guard step != .closedApp else { return false }
            pastes.append(contents)
            return true
        })
    switch step {
    case .none: precondition(outcome == .sent && pastes == ["OCR"])
    case .writeFailure: precondition(outcome == .writeFailed && pastes.isEmpty)
    case .closedApp: precondition(outcome == .destinationUnavailable && pastes.isEmpty)
    default: precondition(outcome == .clipboardChanged && contents == "user copy" && pastes.isEmpty)
    }
    print("PASS", step)
}
