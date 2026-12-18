# Csoport: 40
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: AOO Animation Crawl From Bottom Support
  Scenario: Check OOXML(MS PowerPoint) support with feature Crawl From Bottom Direction Effect Extrance Animation Effect in AOO
    Given an apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5
    And I open it in AOO
    Then it can be opened successfully
    And playing it by main menu or press F5 displays the same effect between MS PowerPoint and AOO Impress

Feature: AOO Chart Context Menu TrendLine
  Scenario: Test context menu can work well when select Legend
    Given a new spreadsheet document
    When I input some data and create a chart
    And I add chart title, grid, and data series
    And I select one data series and click right mouse button
    Then a context menu pops up
    When I select Create Trend Line
    Then trend line is created successfully
    When I select the trend line and right click mouse
    Then a context menu pops up
    When I select Format Trend Line
    Then a Format Trend Line dialog pops up
    When I make some changes and click ok
    Then changes are applied to trend line successfully
    When I select Create Trend Line Equation
    Then equation is created correctly
    When I select Format Trend Line Equation
    Then a Format Trend Line Equation dialog pops up
    And I make some changes and click OK
    Then setting is applied correctly
    When I select Delete Trend Line Equation
    Then it is deleted correctly
    When I select Create R2 and Trend Line Equation
    Then the trend line is created
    When I select the Equation text box and right click mouse
    And I select Delete R2
    Then R2 is deleted correctly
    When I select Position and Size
    Then a Position and Size dialog pops up
    And I make some changes and click ok
    Then changes are applied correctly

Feature: AOO TOC Settings Built-in Format Simple
  Scenario: Verify Built-in TOC styles have same looking with MS Word 2003
    Given a sample file from http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9
    When I check the TOC in the first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well where Ctrl+Click on TOC entry jumps to corresponding content
    When I update TOC
    Then TOC after update is same as before update

Feature: AOO AutoFit Column
  Scenario: Test AutoFit for table columns
    Given a new Text Document
    When I create a table and insert another table in a cell
    And I input some data in the inner table with different string lengths
    And I move the cursor to the inner table
    And I change column width
    And I select menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    When I perform Undo and Redo
    Then the operations are performed successfully

Feature: AOO Pure Text Emphasis
  Background:
    Given I have opened AOO
  Scenario: Test set pure text emphasis effect
    Given a new text document
    When I insert some text and set emphasis effect as ACCENT_ABOVE
    Then the setting is successful
    When I repeat for ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, and DISK_ABOVE
    Then the setting is successful
    When I save to odt and close and reopen to check the emphasis effect
    Then the effect is the same as the original setting
    When I save to doc and close and reopen to check the emphasis effect
    Then the effect is the same as the original setting
    And I close AOO
