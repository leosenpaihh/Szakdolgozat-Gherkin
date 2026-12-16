# Cluster: 43
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Subtotals in spreadsheet documents

  Background:
    Given a spreadsheet document is created

  Scenario Outline: Calculate subtotals for selected data
    Given data is input into a range of cells from <start> to <end>
    And the first row of the range contains column labels
    When the area in the sheet to calculate subtotals for is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to add subtotals to is selected in the "Group By" box
    And the checkboxes for columns containing values to subtotal are selected in the "Calculate subtotals for" box
    And the function to calculate subtotals is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the group options

    Examples:
      | start   | end     |
      | row 1048560 | row 1048570 |
      | column 1000 | column 1024 |

  Scenario Outline: Insert page break between groups when calculating subtotals
    Given data is input into a range of cells from <start> to <end>
    And the first row of the range contains column labels
    When the area in the sheet to calculate subtotals for is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to add subtotals to is selected in the "Group By" box
    And the checkboxes for columns containing values to subtotal are selected in the "Calculate subtotals for" box
    And the function to calculate subtotals is selected in the "Use function" box
    And the "Option" tab page is opened
    And the "Page break between groups" checkbox is selected
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of the current level and its upper level

    Examples:
      | start        | end          |
      | row 1048560  | row 1048570  |
      | column 1000  | column 1024  |

  Scenario: Insert page break between groups on existing data
    Given the area in the sheet to calculate subtotals for is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to add subtotals to is selected in the "Group By" box
    And the checkboxes for columns containing values to subtotal are selected in the "Calculate subtotals for" box
    And the function to calculate subtotals is selected in the "Use function" box
    And the "Option" tab page is opened
    And the "Page break between groups" checkbox is selected
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of the current level and its upper level