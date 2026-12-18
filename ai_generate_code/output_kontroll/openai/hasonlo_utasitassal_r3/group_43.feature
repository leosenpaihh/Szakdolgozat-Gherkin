# Csoport: 43
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Data Subtotals Functionality

  Background: 
    Given a spreadsheet document is created
  
  Scenario Outline: Calculate subtotals with page break between groups
    Given Input data into a range of cells from row <start_row> to <end_row>. The first row of the range is column labels.
    And Select the area in the sheet that you want to calculate subtotals for.
    When Click 'Data -) Subtotals'
    Then The 'Subtotals' dialog appears.
    And In the 'Group By' box, select the column that you want to add the subtotals to.
    And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal.
    And In the 'Use function' box, select the function that you want to use to calculate the subtotals.
    And Click 'Option' tab page, and select 'Page break between groups' check box.
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data.
    But there is no page break between each last subtotaled data of current level and its upper level

  Examples: 
    | start_row | end_row |
    | 1048560   | 1048570 |
    | 1000      | 1024    |
