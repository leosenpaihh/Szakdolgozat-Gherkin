# Csoport: 74
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: TOC Outline-Level Formatting
  Scenario: Verify outline-level formatting in TOC matches MS Word 2003
    Given there are 4 ways to mark text to include in a TOC: built-in heading styles, outline-level formatting, custom heading styles, and TC fields
    And this test case focuses on outline-level formatting
    And it verifies whether outline-level formatting entry shown in TOC is the same as that in MS Word 2003
    And the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved as successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result is obtained as in the corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

Feature: Chart Context Menu Data Series
  Scenario: Verify context menu works when Data Series is selected
    Given a new sc document is created and some data is input and a chart is created
    And chart title, grid, and data series are added with all chart elements enabled
    When data series is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu pops up and 3D view is not displayed if the chart is not a 3D type
    When Create Trend Line is selected
    Then the Trend Line dialog pops up
    When some changes are made and Ok is clicked
    Then a trend line is created for this data series
    When this data series is selected again and the mouse is right-clicked
    Then the context menu pops up with Format Trend Line and Delete Trend Line added
    When Create Trend Line Equation is selected
    Then an equation is created
    When step 7 is repeated
    Then the context menu pops up as expected
    When Create Mean Value Line is selected
    Then a Mean Value line is added
    When step 7 is repeated
    Then the context menu pops up as expected
    When Format Mean Value Line is selected
    Then the dialog pops up
    When some changes are made and Ok is clicked
    Then the setting is applied
    When step 7 is repeated
    Then the context menu is displayed
    When Create Y Error Bars is selected
    Then the dialog pops up
    When some changes are made and Ok is clicked
    Then the setting is applied correctly
    When step 7 is repeated
    Then the context menu pops up with Delete Trendline shown as Delete Trend Line
    When Format Y Error Bars is selected
    Then the Error bars dialog pops up
    When some changes are made and Ok is clicked
    Then the changes are applied correctly
    When step 7 is repeated and Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars are selected respectively from the context menu
    Then they are deleted successfully
    And the manual importance is recorded
