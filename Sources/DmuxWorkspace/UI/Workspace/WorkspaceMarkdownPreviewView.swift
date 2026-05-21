import MarkdownUI
import SwiftUI

struct WorkspaceMarkdownPreviewView: View {
    let text: String
    let editorTheme: ProjectFileEditorTheme

    var body: some View {
        ScrollView(.vertical) {
            Markdown(text)
                .markdownTheme(.gitHub)
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color(nsColor: editorTheme.nsBackgroundColor))
    }
}
