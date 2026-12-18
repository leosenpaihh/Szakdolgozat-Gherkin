# Csoport: 43
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Data Subtotals

  Background:
    Given a spreadsheet document is created

  Scenario Outline: Calculate subtotals with page break between groups
    Given data is entered into a range of cells from <range>
    And the first row of the range is column labels
    When the area to calculate subtotals for is selected
    And 'Data - Subtotals' is clicked
    Then the 'Subtotals' dialog appears
    When the column to group by is selected in the 'Group By' box
    And the columns to subtotal are selected in the 'Calculate subtotals for' box
    And the function to use is selected in the 'Use function' box
    And the 'Option' tab page is clicked and 'Page break between groups' is selected
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    And there is no page break between each last subtotaled data of current level and its upper level

    Examples:
      | range |
      | row 1048560 to 1048570 |
      | Column 1000 to Column 1024 (Column ALM and Column AMJ) |

  Scenario: Calculate subtotals without page break between groups on 1M rows data
    Given data is entered into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    When the area to calculate subtotals for is selected
    And 'Data - Subtotals' is clicked
    Then the 'Subtotals' dialog appears
    When the column to group by is selected in the 'Group By' box
    And the columns to subtotal are selected in the 'Calculate subtotals for' box
    And the function to use is selected in the 'Use function' box
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And no blue page break line is inserted after each group of subtotaled data

  Scenario: Calculate subtotals with page break between groups on selected area
    Given the area to calculate subtotals for is selected
    When 'Data - Subtotals' is clicked
    Then the 'Subtotals' dialog appears
    When the column to group by is selected in the 'Group By' box
    And the columns to subtotal are selected in the 'Calculate subtotals for' box
    And the function to use is selected in the 'Use function' box
    And the 'Option' tab page is clicked and 'Page break between groups' is selected
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    And there is no page break between each last subtotaled data of current level and its upper level
