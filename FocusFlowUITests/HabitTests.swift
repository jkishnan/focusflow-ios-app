import XCTest

final class HabitTests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }
    
    func testAddHabit() {
        
        let nameField = app.textFields["Habit name"]
        let intervalField = app.textFields["Interval (minutes)"]
        let addButton = app.buttons["Add Habit"]
        
        nameField.tap()
        nameField.typeText("Test Habit")
        
        intervalField.tap()
        intervalField.typeText("1")
        
        addButton.tap()
        
        XCTAssertTrue(app.staticTexts["Test Habit"].exists)
    }
}
