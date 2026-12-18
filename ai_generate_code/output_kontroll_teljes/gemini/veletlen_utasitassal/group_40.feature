# Csoport: 40
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: Apache OpenOffice Feature Compatibility and Functionality Testing

  Scenario: AOOTest-1974 Check Crawl From Bottom Animation support
    Given an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx in MS PowerPoint 2007
    And I play the document in MS PowerPoint 2007
    And I open the document in AOO
    Then I play the document in AOO Impress
    And the animation displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-735 Verify Chart TrendLine Context Menu
    Given a new spreadsheet document with chart data
    When I add chart elements including title, grid, and data series
    And I select a data series and right click
    And I select Create Trend Line
    Then a trend line is created successfully
    When I select the trend line and right click
    And I select Format Trend Line
    Then the Format Trend Line dialog pops up
    When I make changes and click OK
    Then changes are applied to the trend line
    When I select Create Trend Line Equation
    Then the equation is created correctly
    When I select Format Trend Line Equation
    Then the Format Trend Line Equation dialog pops up
    When I make changes and click OK
    Then the setting is applied correctly
    When I select Delete Trend Line Equation
    Then the trend line equation is deleted
    When I select Create R2 and Trend Line Equation
    Then the trend line is created
    When I select the equation text box and right click
    And I select Delete R2
    Then R2 is deleted correctly
    When I select Position and Size
    Then the Position and Size dialog pops up
    When I make changes and click OK
    Then changes are applied correctly

  Scenario: AOOTest-71 Verify TOC Simple Style formatting
    Given a sample TOC document
    When I check the TOC and compare it with the reference MS Word 2003 screenshot
    Then the TOC in AOO matches MS Word 2003
    And the Ctrl+Click jump function works for TOC entries
    When I update the TOC
    Then the TOC remains the same after update

  Scenario: AOOTest-683 Verify AutoFit Optimal Column Width
    Given a new text document
    When I create a table with an inner table containing data
    And I change the inner table column width
    And I select menu Table then AutoFit then Optimal Column Width
    Then the column width is adjusted to match the cell contents
    When I perform Undo and Redo
    Then the operations are successful

  Scenario Outline: AOOTest-109 Verify Pure Text Emphasis effects
    Given I have a new text document
    When I insert text and set emphasis effect as <effect>
    And I save to <format>
    And I close and reopen the document
    Then the emphasis effect remains the same as the original setting

    Examples:
      | effect          | format |
      | ACCENT_ABOVE    | odt    |
      | ACCENT_BELOW    | odt    |
      | CIRCLE_ABOVE    | odt    |
      | CIRCLE_BELOW    | odt    |
      | DISK_ABOVE      | odt    |
      | ACCENT_ABOVE    | doc    |
      | ACCENT_BELOW    | doc    |
      | CIRCLE_ABOVE    | doc    |
      | CIRCLE_BELOW    | doc    |
      | DISK_ABOVE      | doc    |
