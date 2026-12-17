import PDFKit
import SwiftUI

/// Shows a PDF. SwiftUI has no PDF view of its own, so this wraps PDFKit's
/// `PDFView`, which gives scrolling, zooming and text selection for free.
struct PDFDocumentView: UIViewRepresentable {
    let document: PDFDocument

    func makeUIView(context: Context) -> PDFView {
        let view = PDFView()
        view.autoScales = true
        view.displayMode = .singlePageContinuous
        view.displayDirection = .vertical
        view.backgroundColor = .clear
        view.document = document
        return view
    }

    func updateUIView(_ uiView: PDFView, context: Context) {
        guard uiView.document !== document else { return }
        uiView.document = document
    }
}
