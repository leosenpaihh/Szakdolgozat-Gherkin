# Csoport: 74
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: TOC Mark Text Outline Level Formatting

  Background:
    Given there are 4 ways to mark text to include in a TOC: 
      | Built-in heading styles     |
      | Outline-level formatting    |
      | Custom heading styles       |
      | TC fields                  | 
      
  Scenario: Verify Outline-level formatting in TOC
    Given I start AOO and open the sample file
    Then the sample file was opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then save as successfully
    When I close the new saved DOC file, and repeat step 1 and step 2 for the new saved DOC file in AOO
    Then I have the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    Given I open the original sample file in AOO writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

Feature: Chart Context Menu Data Series

  Scenario: Test context menu for data series
    Given I create a new document, input some data, and create a chart
    When I add chart title, grid, data series etc
    Then all chart elements should be enabled
    When I select data series
    Then the chart area is selected correctly
    When I right click the mouse
    Then the context menu pops up
    When I select Create Trend Line
    Then the trend line dialog is presented
    When I make some change and click Ok
    Then the trend line is created for this data series
    When I select this data series again and right click the mouse
    Then the context menu shows Format Trend Line and Delete Trend Line
    When I select Create Trend Line Equation
    Then an equation is created
    When I repeat the previous step
    Then the context menu is shown
    When I select Create Mean Value Line
    Then the mean value line is added
    When I repeat the previous step
    Then the context menu is shown
    When I select Format Mean Value Line
    Then the dialog pops up
    When I make some change and click Ok
    Then the setting is applied
    When I repeat the previous step
    Then I create Y Error Bars
    When I make some change and click Ok
    Then the setting is applied correctly
    When I repeat the previous step
    Then the context menu is shown
    When I select Format Y Error Bars
    Then the error bars dialog pops up
    When I make some changes and click Ok
    Then the changes are applied correctly
    When I select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively
    Then I can delete successfully
    And I note the importance
