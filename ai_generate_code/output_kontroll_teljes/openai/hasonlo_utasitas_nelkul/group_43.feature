# Csoport: 43
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Data Subtotals Functionality

  Background:
    Given a spreadsheet document is created

  Scenario: Create subtotals with page break between groups
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    And select the area in the sheet that you want to calculate subtotals for
    When I click 'Data-) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    And I click 'Option' tab page and select 'Page break between groups' check box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level

  Scenario: Create subtotals without page break between groups
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    And select the area in the sheet that you want to calculate subtotals for
    When I click 'Data-) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: Create subtotals with page break between groups in a larger column range
    Given input data into a range of cells between Column 1000 and Column 1024
    And the first row of the range is column labels
    And select the area in the sheet that you want to calculate subtotals for
    When I click 'Data-) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    And I click 'Option' tab page and select 'Page break between groups' check box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level
