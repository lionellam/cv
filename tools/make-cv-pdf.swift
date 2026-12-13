// Makes the real-text CV PDF (files/lionellam-cv.pdf) from the Claude Design pages.
// Usage: swift tools/make-cv-pdf.swift <folder with Main.dc.html, Page-2.dc.html …> <output.pdf>
// Pages are rendered with WebKit (Safari's engine) at A4 and merged with PDFKit.
// The design files are not changed; two print fixes are added while rendering:
//  - joined letters (ligatures) off, so "Office" doesn't read back as "O!ce" in job application systems
//  - bullets drawn with CSS, because WebKit places list markers further left than the design shows
//    (positioned in px for the 16px and 15px line heights the design uses; "lh" units proved unreliable)
import WebKit
import PDFKit

let args = CommandLine.arguments
guard args.count == 3 else { print("usage: swift make-cv-pdf.swift <pages folder> <output.pdf>"); exit(1) }
let dir = URL(fileURLWithPath: args[1], isDirectory: true).standardizedFileURL
let fm = FileManager.default
var names = ["Main"]
var n = 2
while fm.fileExists(atPath: dir.appendingPathComponent("Page-\(n).dc.html").path) { names.append("Page-\(n)"); n += 1 }

let css = """
*{font-variant-ligatures:none!important;font-feature-settings:"liga" 0,"clig" 0!important}
ul{list-style:none!important}li{position:relative}
li::before{content:"";position:absolute;left:-9.5px;top:6px;width:4px;height:4px;border-radius:50%;background:currentColor}
ul[style*="line-height: 15px"] li::before{top:5.5px}
ul ul li::before{background:none;box-sizing:border-box;border:0.9px solid currentColor;width:5px;height:5px;left:-10px;top:5px}
"""
let js = "const s=document.createElement('style');s.textContent=\(String(reflecting: css));document.head.appendChild(s);"

class Nav: NSObject, WKNavigationDelegate { var done = false; func webView(_ w: WKWebView, didFinish n: WKNavigation!) { done = true } }
func spin(_ c: () -> Bool) { while !c() { RunLoop.main.run(until: Date().addingTimeInterval(0.05)) } }

let a4 = CGRect(x: 0, y: 0, width: 595.5, height: 842.25)   // A4 in points; the 794×1123 px design at 0.75
let out = PDFDocument()
for (i, name) in names.enumerated() {
  let cfg = WKWebViewConfiguration()
  cfg.userContentController.addUserScript(WKUserScript(source: js, injectionTime: .atDocumentEnd, forMainFrameOnly: true))
  let w = WKWebView(frame: NSRect(origin: .zero, size: a4.size), configuration: cfg)
  let nav = Nav(); w.navigationDelegate = nav; w.pageZoom = 0.75
  w.loadFileURL(dir.appendingPathComponent(name + ".dc.html"), allowingReadAccessTo: dir); spin { nav.done }
  var fonts: String?
  w.callAsyncJavaScript("await document.fonts.ready; return [...document.fonts].filter(f=>f.status=='loaded').length + ' fonts loaded'", arguments: [:], in: nil, in: .page) { r in fonts = (try? r.get()).map { "\($0 ?? "")" } ?? "font check failed" }
  spin { fonts != nil }
  RunLoop.main.run(until: Date().addingTimeInterval(0.5))
  let pc = WKPDFConfiguration(); pc.rect = a4
  var data: Data?; var failed = false
  w.createPDF(configuration: pc) { r in switch r { case .success(let d): data = d; case .failure: failed = true } }
  spin { data != nil || failed }
  guard let d = data, let page = PDFDocument(data: d)?.page(at: 0) else { print("\(name): PDF failed"); exit(1) }
  print("\(name): \(fonts!), \(page.annotations.count) links")
  out.insert(page, at: i)
}
out.documentAttributes = [PDFDocumentAttribute.titleAttribute: "Lionel Lam CV", PDFDocumentAttribute.authorAttribute: "Lionel Lam"]
guard out.write(to: URL(fileURLWithPath: args[2])) else { print("could not write \(args[2])"); exit(1) }
print("\(names.count) pages written to \(args[2])")
