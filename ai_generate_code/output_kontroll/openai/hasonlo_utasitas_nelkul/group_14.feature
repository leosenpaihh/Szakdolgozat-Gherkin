# Csoport: 14
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html

Feature: Data Subtotals Functionality

  Background: 
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for Subtotals

  Scenario: Calculate subtotals using StDevP population function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'StDevP(population)' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(8,...) shown in formula bar

  Scenario: No column selected for Group by
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select '-none-' on each tab page in the 'Group by' combo box
    And I ensure there is no check box checked in the 'Calculate subtotals for' box on '1st Group', '2nd Group', and '3rd Group' tab pages
    And I click 'OK' button
    Then there is no subtotal result displayed

  Scenario: Calculate subtotals using Sum function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select a column label which will be used to group the data in the 'Group by' combo box
    And I select a check box of the column labels which contains numbers that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Sum' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(9,...) shown in formula bar

  Scenario: Calculate subtotals using Product function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Product' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(6,...) shown in formula bar

  Scenario: Calculate subtotals using Min function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Min' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(5,...) shown in formula bar

  Scenario: Calculate subtotals using Var(sample) function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Var(sample)' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(10,...) shown in formula bar

  Scenario: Calculate subtotals using Max function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Max' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(4,...) shown in formula bar

  Scenario: Calculate subtotals using Count(numbers only) function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select a column label which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Count(numbers only)' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(2,...) shown in formula bar

  Scenario: Calculate subtotals using Average function
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    And I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Average' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(1,...) shown in formula bar
