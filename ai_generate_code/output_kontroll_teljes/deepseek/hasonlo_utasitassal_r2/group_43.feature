# Csoport: 43
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Subtotals functionality in spreadsheet documents

  Scenario Outline: Calculate subtotals with page break between groups
    Given a spreadsheet document is created
    When data is input into a range of cells from <start> to <end>
    And the first row of the range contains column labels
    And the area for subtotal calculation is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to group by is selected in the "Group By" box
    And the columns to subtotal are checked in the "Calculate subtotals for" box
    And the function is selected in the "Use function" box
    And the "Page break between groups" checkbox is selected on the "Option" tab
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of the current level and its upper level

    Examples:
      | start   | end     |
      | 1048560 | 1048570 |
      | Column 1000 | Column 1024 |

  Scenario: Calculate subtotals without page break
    Given a spreadsheet document is created
    When data is input into a range of cells from row 1048560 to 1048570
    And the first row of the range contains column labels
    And the area for subtotal calculation is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to group by is selected in the "Group By" box
    And the columns to subtotal are checked in the "Calculate subtotals for" box
    And the function is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
