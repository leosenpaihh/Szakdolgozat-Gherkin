# Csoport: 43
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Subtotals Calculation in Spreadsheet

  Background: 
    Given a spreadsheet document is open
  
  Scenario Outline: Calculate subtotals with page break between groups
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    And select the area in the sheet that you want to calculate subtotals for
    When click 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    And in the 'Group By' box, select the column that you want to add the subtotals to
    And in the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
    And in the 'Use function' box, select the function that you want to use to calculate the subtotals
    And click 'Option' tab page and select 'Page break between groups' check box
    And click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data

  Examples:
    | Case                                         |
    | AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups |
    | AOOTest-370_Data-Subtotals_Page_break_between_groups |
    | AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups |
  
  Scenario: Calculate subtotals without page break
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    And select the area in the sheet that you want to calculate subtotals for
    When click 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    And in the 'Group By' box, select the column that you want to add the subtotals to
    And in the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
    And in the 'Use function' box, select the function that you want to use to calculate the subtotals
    And click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
