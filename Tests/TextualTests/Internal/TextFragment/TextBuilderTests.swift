#if os(macOS)
  import SwiftUI
  import Testing

  @testable import Textual

  @MainActor
  struct TextBuilderTests {
    @Test func renderingManyAttributedRunsDoesNotOverflowStack() {
      let renderer = ImageRenderer(
        // Enough to overflow the 8 MB main stack of a Mac when runs nest one per level; an iPhone's
        // is 1 MB, and overflowed at under 1,900.
        content: TextFragment(Self.attributedStringWithManyRuns(count: 30_000))
          .frame(width: 320)
          .fixedSize(horizontal: false, vertical: true)
          .coordinateSpace(.textContainer)
      )
      renderer.proposedSize = .init(width: 320, height: 4_000)

      #expect(renderer.nsImage != nil)
    }

    private static func attributedStringWithManyRuns(count: Int) -> AttributedString {
      (0..<count).reduce(into: AttributedString()) { result, index in
        var fragment = AttributedString(index.isMultiple(of: 40) ? "\n" : "x")
        fragment.font = index.isMultiple(of: 2) ? .body.bold() : .body
        result += fragment
      }
    }
  }
#endif
