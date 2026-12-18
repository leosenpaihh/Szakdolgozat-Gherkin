# Csoport: 43
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Spreadsheet Subtotal Functionality

  Scenario: AOOTest-353 Subtotals with page break for 1M rows
    Given a spreadsheet document is created
    And data is input in cells from row 1048560 to 1048570 including column labels
    And the area for subtotals is selected
    When I click Data then Subtotals
    Then the Subtotals dialog appears
    And I select the group column in the Group By box
    And I select the columns to subtotal in the Calculate subtotals for box
    And I select the function in the Use function box
    And I click the Option tab and select Page break between groups
    And I click OK
    Then the subtotal result is displayed in hierarchy with a blue page break line after each group

  Scenario: AOOTest-352 Subtotals for 1M rows
    Given data is input in cells from row 1048560 to 1048570 including column labels
    And the area for subtotals is selected
    When I click Data then Subtotals
    Then the Subtotals dialog appears
    And I select the group column in the Group By box
    And I select the columns to subtotal in the Calculate subtotals for box
    And I select the function in the Use function box
    And I click OK
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: AOOTest-370 Subtotals with page break
    Given a spreadsheet document is created
    And the area for subtotals is selected
    When I click Data then Subtotals
    Then the Subtotals dialog appears
    And I select the group column in the Group By box
    And I select the columns to subtotal in the Calculate subtotals for box
    And I select the function in the Use function box
    And I click the Option tab and select Page break between groups
    And I click OK
    Then the subtotal result is displayed in hierarchy with a blue page break line after each group

  Scenario: AOOTest-376 Subtotals with page break for 1024 columns
    Given a spreadsheet document is created
    And data is input in cells between Column 1000 and Column 1024 including column labels
    And the area for subtotals is selected
    When I click Data then Subtotals
    Then the Subtotals dialog appears
    And I select the group column in the Group By box
    And I select the columns to subtotal in the Calculate subtotals for box
    And I select the function in the Use function box
    And I click the Option tab and select Page break between groups
    And I click OK
    Then the subtotal result is displayed in hierarchy with a blue page break line after each group
