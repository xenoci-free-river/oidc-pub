import XCTest
final class AppUITests: XCTestCase {
  func testCounter() {
    let app = XCUIApplication(); app.launch()
    let t0 = Date()
    app.buttons["increment"].tap()
    let tapMs = Int(Date().timeIntervalSince(t0) * 1000)
    let t1 = Date()
    let field = app.textFields["input"]; field.tap(); field.typeText("Hello123")
    let typeMs = Int(Date().timeIntervalSince(t1) * 1000)
    let t2 = Date()
    let tree = app.debugDescription
    let treeMs = Int(Date().timeIntervalSince(t2) * 1000)
    print("XCI_TIMING tap_ms=\(tapMs) type_ms=\(typeMs) tree_ms=\(treeMs) tree_bytes=\(tree.utf8.count)")
    print("XCI_TREE_BEGIN"); print(tree); print("XCI_TREE_END")
    XCTAssertEqual(app.staticTexts["counter"].label, "Count: 1")
  }
}
