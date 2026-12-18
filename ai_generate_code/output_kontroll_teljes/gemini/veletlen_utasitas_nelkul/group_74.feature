# Csoport: 74
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: TOC Outline Level Formatting
  Scenario: Verify TOC outline-level formatting compatibility
    Given I start AOO and open the sample file
    When I check the TOC in the first page
    Then the TOC in AOO should match the TOC in MS Word 2003
    When I save the file as DOC format
    And I close and reopen the saved DOC file in AOO
    Then the TOC result should be the same as before
    And when I open the saved DOC file in MS Word 2003 the TOC should display correctly
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as in MS Word 2003

Feature: Chart Context Menu Data Series
  Scenario: Verify context menu functionality for data series in charts
    Given I create a new spreadsheet document
    And I input data and create a chart
    And I add chart elements including title grid and data series
    When I select the data series
    And I right click the mouse
    Then a context menu should pop up
    When I select Create Trend Line
    Then the Trend Line dialog should pop up
    When I make changes and click Ok
    Then a trend line should be created
    When I select the data series again
    And I right click the mouse
    Then the context menu should include Format Trend Line and Delete Trend Line
    When I select Create Trend Line Equation
    Then an equation should be created
    When I select Create Mean Value Line
    Then a Mean Value line should be added
    When I select Format Mean Value Line
    Then the format dialog should pop up
    When I make changes and click Ok
    Then the settings should be applied
    When I select Create Y Error Bars
    Then the Y Error Bars dialog should pop up
    When I make changes and click Ok
    Then settings should be applied correctly
    When I select Format Y Error Bars
    Then the Error bars dialog should pop up
    When I make changes and click Ok
    Then changes should be applied correctly
    And I can successfully delete the Trend Line, Trend Line Equation, Mean Value Line, and Y Error Bars using the context menu
