# Csoport: 43
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Data Subtotals Functionality

  Background: 
    Given a spreadsheet document is created

  Scenario Outline: Add subtotals to data in the spreadsheet
    Given input data into a range of cells from row <startRow> to row <endRow>
    And select the area in the sheet that you want to calculate subtotals for
    When I click 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    And in the 'Group By' box, I select the column that I want to add the subtotals to
    And in the 'Calculate subtotals for' box, I select the check boxes for the columns containing the values that I want to subtotal
    And in the 'Use function' box, I select the function that I want to use to calculate the subtotals
    And I click 'Option' tab page and select 'Page break between groups' check box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data

  Examples:
    | startRow | endRow |
    | 1048560  | 1048570 |
    | 1048560  | 1048570 |
    | 1000     | 1024    |
