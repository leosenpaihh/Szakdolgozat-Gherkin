# Csoport: 40
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: Animation Extrance Crawl From Bottom Direction Effect in AOO
  Background:
    Given I have an apache.org account
    And I have the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx

  Scenario: Check OOXML(MS PowerPoint) support with Crawl From Bottom Direction Effect
    When I open the sample document in MS PowerPoint 2007
    And I play it by main menu
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu
    Then it displays same between MS PowerPoint and AOO Impress

Feature: Chart Context Menu Trend Line in AOO
  Background:
    Given I create a new sc document and input some data

  Scenario: Test context menu functionality with Legend
    When I create a chart
    And I add chart title, grid, and data series
    And I select one data series and right click
    Then a context menu should pop up
    When I select Create Trend Line
    Then the trend line should be created successfully
    When I select the trend line and right click
    Then a context menu should pop up
    When I select Format Trend Line
    Then Trend Line dialog should pop up
    When I make some changes and click ok
    Then changes should be applied to trend line successfully
    When I repeat the previous step and select Create Trend Line Equation
    Then the equation should be created correctly
    When I repeat the previous step
    Then I should check the context menu for the below options
    When I select Format Trend Line Equation
    Then a relevant picture should pop up
    When I make some changes and click OK
    Then the setting should be applied correctly
    When I repeat the previous step and select Delete Trend Line Equation
    Then it should delete correctly
    When I repeat the previous step and select Create R2 and Trend Line Equation
    Then the trend line should be created as shown
    When I select the Equation text box and right click
    Then a context menu should pop up
    When I select Delete R2
    Then R2 should be deleted correctly
    When I repeat the previous step
    Then I should select Position and Size
    When a Position and Size dialog should pop up
    When I make some changes and click ok
    Then changes should be applied correctly

Feature: Built-in TOC styles comparison in AOO
  Background:
    Given I have a sample file to verify

  Scenario: Check Built-in TOC styles against MS Word 2003
    When I check the TOC in the first page
    Then I should compare it with that in MS Word 2003
    And I should see that the TOC in AOO is the same as in MS Word 2003
    When I update the TOC
    Then the TOC after update should be the same as before update

Feature: AutoFit Column in AOO
  Background:
    Given I create a new Text Document

  Scenario: Verify AutoFit functionality
    When I create a table and insert another table in a cell
    And I input some data in the inner table
    And I change the column width 
    When I select menu Table -> AutoFit -> Optimal Column Width
    Then the column width should be adjusted to match the contents of the cell
    When I perform Undo/Redo
    Then it should be successful

Feature: Pure Text Emphasis in AOO
  Background:
    Given I have opened AOO

  Scenario: Test pure text emphasis effects and save functionality
    When I create a new text document
    And I insert some text and set emphasis effect as ACCENT_ABOVE
    Then the setting should be successful
    When I repeat the previous step for 8 times and set emphasis effects
    Then all settings should be successful
    When I save to odt, close and reopen
    Then the emphasis effect should match the settings from previous steps
    When I save to doc, close and reopen
    Then the emphasis effect should match the settings from previous steps
    When I close AOO
    Then I should be able to exit successfully
