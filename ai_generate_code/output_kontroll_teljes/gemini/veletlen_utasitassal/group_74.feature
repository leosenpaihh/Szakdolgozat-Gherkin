# Csoport: 74
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: TOC Outline Level Formatting and Chart Context Menu Functionality

  Scenario: Verify TOC Outline Level Formatting compatibility
    Given I have the sample file for Outline-level formatting
    When I open the sample file in AOO
    Then the TOC should match the TOC in MS Word 2003
    And I save the file as "DOC" format
    And I reopen the "DOC" file in AOO
    Then the TOC should match the TOC in MS Word 2003
    And I reopen the "DOC" file in MS Word 2003
    Then the TOC should display the same as the original file
    And I open the original sample file in AOO
    And I save the file as "ODT" format
    And I reopen the "ODT" file in AOO
    Then the TOC should match the TOC in MS Word 2003

  Scenario Outline: Verify Chart Data Series context menu operations
    Given a new spreadsheet document with chart data
    When I create a chart with "<element>"
    And I select the data series
    And I right click the mouse to open the context menu
    And I select "<action>" from the context menu
    Then the "<result>" should be performed correctly
    And I right click the data series again to see the updated context menu
    Examples:
      | element | action | result |
      | data series | Create Trend Line | Trend line is created |
      | data series | Create Trend Line Equation | Equation is created |
      | data series | Create Mean Value Line | Mean Value line is added |
      | data series | Format Mean Value Line | Mean Value Line dialog opens |
      | data series | Create Y Error Bars | Y Error Bars dialog opens |
      | data series | Format Y Error Bars | Error bars dialog opens |

  Scenario: Verify deletion of chart elements
    Given I have a chart with multiple data series elements
    When I select the data series
    And I select "Delete Trend Line" from the context menu
    And I select "Delete Trend Line Equation" from the context menu
    And I select "Delete Mean Value Line" from the context menu
    And I select "Delete Y Error Bars" from the context menu
    Then all selected elements should be deleted successfully
